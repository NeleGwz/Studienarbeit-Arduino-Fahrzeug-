"""Auswertung Testkonzept 2: Uebertragung, Ausfuehrung und Sicherheit.

Eingabe: Messdaten-CSV aus test2.js mit Spalten wie sequence_id, command,
rtt_ms, processing_us, status, passed, distance_m und scenario.
Optional kann eine Fahrzeug-Log-CSV mit sequence_id, executed_command,
execution_time_ms und event uebergeben werden.

Aufruf:
  python auswertung_testkonzept_2.py eingabe.csv ausgabe_ordner
  python auswertung_testkonzept_2.py eingabe.csv ausgabe_ordner fahrzeug_log.csv
"""
from pathlib import Path
import sys
import numpy as np
import pandas as pd

SUCCESS_STATUS = "EXECUTED"
REQUIRED_SUCCESS_RATE = 0.95
MAX_P95_RTT_MS = 100.0
MAX_DANGEROUS_ERRORS = 0


# Konfidenzintervall berechnen
def wilson(k, n, z=1.96):
    if n == 0:
        return np.nan, np.nan
    p = k / n
    den = 1 + z**2 / n
    mid = (p + z**2 / (2*n)) / den
    half = z * np.sqrt(p*(1-p)/n + z**2/(4*n*n)) / den
    return mid-half, mid+half


# Perzentil berechnen
def percentile(series, q):
    x = pd.to_numeric(series, errors="coerce").dropna()
    return float(x.quantile(q)) if len(x) else np.nan


# Gruppenkennzahlen berechnen
def metrics(group):
    n = len(group)
    success = group["status"].eq(SUCCESS_STATUS)
    k = int(success.sum())
    lo, hi = wilson(k, n)
    rtt = pd.to_numeric(group.loc[success, "rtt_ms"], errors="coerce")
    processing = pd.to_numeric(group.loc[success, "processing_us"], errors="coerce")
    dangerous = group["status"].isin(["WRONG_COMMAND", "OUT_OF_ORDER", "STALE", "DUPLICATE_ACK"])
    return pd.Series({
        "n": n,
        "erfolgreich": k,
        "erfolgsrate": k/n if n else np.nan,
        "ki95_unten": lo,
        "ki95_oben": hi,
        "timeouts": int(group["status"].eq("TIMEOUT").sum()),
        "nicht_verbunden": int(group["status"].eq("NOT_CONNECTED").sum()),
        "falsche_oder_ungeordnete_befehle": int(dangerous.sum()),
        "rtt_mittel_ms": rtt.mean(),
        "rtt_median_ms": rtt.median(),
        "rtt_p95_ms": percentile(rtt, .95),
        "rtt_max_ms": rtt.max(),
        "verarbeitung_mittel_us": processing.mean(),
    })


# Wahrheitswert erkennen
def bool_value(x):
    return str(x).strip().lower() in {"true", "1", "ja", "yes"}


# CSV-Daten auswerten
def main(input_csv, output_dir, vehicle_log=None):
    out = Path(output_dir)
    out.mkdir(parents=True, exist_ok=True)
    df = pd.read_csv(input_csv, sep=None, engine="python")

    required = {"sequence_id", "command", "status", "rtt_ms", "processing_us"}
    missing = required - set(df.columns)
    if missing:
        raise SystemExit(f"Fehlende Spalten: {sorted(missing)}")

    df["command"] = df["command"].astype(str).str.strip().str.upper()
    df["status"] = df["status"].astype(str).str.strip().str.upper()
    df["sequence_id"] = pd.to_numeric(df["sequence_id"], errors="coerce")
    df["rtt_ms"] = pd.to_numeric(df["rtt_ms"], errors="coerce")
    df["processing_us"] = pd.to_numeric(df["processing_us"], errors="coerce")

    # Eingaben prüfen
    duplicate_ids = int(df["sequence_id"].duplicated(keep=False).sum())
    invalid_commands = int((~df["command"].isin(list("FBLRS"))).sum())

    # Gesamturteil berechnen
    summary = metrics(df).to_frame("gesamt").T
    summary["doppelte_sequence_ids"] = duplicate_ids
    summary["ungueltige_befehle"] = invalid_commands

    p95 = summary.iloc[0]["rtt_p95_ms"]
    passed = (
        summary.iloc[0]["erfolgsrate"] >= REQUIRED_SUCCESS_RATE
        and pd.notna(p95) and p95 <= MAX_P95_RTT_MS
        and summary.iloc[0]["falsche_oder_ungeordnete_befehle"] <= MAX_DANGEROUS_ERRORS
        and duplicate_ids == 0
        and invalid_commands == 0
    )
    summary["gesamturteil"] = "BESTANDEN" if passed else "NICHT_BESTANDEN"
    summary.to_csv(out / "kennzahlen_gesamt.csv", index=False)

    # Gruppenauswertungen speichern
    for column in ["command", "distance_m", "scenario"]:
        if column in df.columns:
            table = df.groupby(column, dropna=False).apply(metrics, include_groups=False)
            table.to_csv(out / f"kennzahlen_je_{column}.csv")

    # Statusverteilung speichern
    status_counts = df["status"].value_counts(dropna=False).rename_axis("status").to_frame("anzahl")
    status_counts["anteil"] = status_counts["anzahl"] / len(df) if len(df) else np.nan
    status_counts.to_csv(out / "statusverteilung.csv")

    failed = df[df["status"] != SUCCESS_STATUS].copy()
    failed.to_csv(out / "fehlgeschlagene_befehle.csv", index=False)

    # Fahrzeugprotokoll abgleichen
    if vehicle_log:
        car = pd.read_csv(vehicle_log, sep=None, engine="python")
        if {"sequence_id", "executed_command"}.issubset(car.columns):
            car["sequence_id"] = pd.to_numeric(car["sequence_id"], errors="coerce")
            car["executed_command"] = car["executed_command"].astype(str).str.upper()
            merged = df.merge(car, on="sequence_id", how="left", suffixes=("_sender", "_vehicle"))
            merged["command_match"] = merged["command"].eq(merged["executed_command"])
            merged.to_csv(out / "abgleich_sender_fahrzeug.csv", index=False)
            pd.DataFrame([{
                "befehle_sender": len(df),
                "im_fahrzeuglog_gefunden": int(merged["executed_command"].notna().sum()),
                "korrekt_umgesetzt": int(merged["command_match"].sum()),
                "abweichungen": int((merged["executed_command"].notna() & ~merged["command_match"]).sum()),
            }]).to_csv(out / "fahrzeug_abgleich_summary.csv", index=False)

    # Sicherheitsversuche erfassen
    safety = pd.DataFrame()
    if "scenario" in df.columns:
        mask = df["scenario"].astype(str).str.upper().str.contains("TIMEOUT|SIGNAL|DISCONNECT|VERBIND")
        safety = df[mask].copy()
    safety.to_csv(out / "sicherheitsversuche.csv", index=False)

    # Ergebnisse ausgeben
    print(summary.to_string(index=False))
    print(f"\nAusgabedateien: {out.resolve()}")
    if safety.empty:
        print("WARNUNG: Keine eindeutig benannten Sicherheitsversuche gefunden.")


if __name__ == "__main__":
    # Kommandozeilenstart
    if len(sys.argv) not in (3, 4):
        raise SystemExit(__doc__)
    main(sys.argv[1], sys.argv[2], sys.argv[3] if len(sys.argv) == 4 else None)
