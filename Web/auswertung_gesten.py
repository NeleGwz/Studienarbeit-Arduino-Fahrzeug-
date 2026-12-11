"""
Auswertung der Gestenerkennungstests (FF1).

Liest alle Versuchs-CSVs (eine Zeile pro Einzelversuch) aus einem Ordner,
berechnet Kennzahlen inkl. 95-%-Konfidenzintervall (Wilson) und erzeugt
Tabellen und Diagramme.

Aufruf:
    python auswertung_gesten.py tests/gesten/daten auswertung/ergebnisse
"""
import sys
from pathlib import Path

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

# Klassen und Schwelle
KLASSEN = ["F", "B", "L", "R", "keine", "unsicher"]
ANFORDERUNG = 0.85


# Wilson-Intervall
def wilson(k, n, z=1.96):
    """Wilson-Intervall berechnen."""
    if n == 0:
        return (np.nan, np.nan)
    p = k / n
    nenner = 1 + z**2 / n
    mitte = (p + z**2 / (2 * n)) / nenner
    breite = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / nenner
    return (mitte - breite, mitte + breite)


# Kennzahlen berechnen
def kennzahlen(df):
    n = len(df)
    k = (df["status"] == "korrekt").sum()
    lo, hi = wilson(k, n)
    return pd.Series({
        "n": n,
        "genauigkeit": k / n if n else np.nan,
        "ki_unten": lo,
        "ki_oben": hi,
        "fehlklass_rate": (df["status"] == "falsch").mean(),
        "nicht_erkannt_rate": (df["status"] == "nicht_erkannt").mean(),
        # Gefährliche Fahrbefehle
        "gefaehrlich_rate": ((df["soll"] == "keine")
                             & df["ist_befehl"].isin(["F", "B", "L", "R"])).mean(),
    })


def main(daten_ordner, ausgabe_ordner):
    # CSV-Dateien einlesen
    aus = Path(ausgabe_ordner)
    aus.mkdir(parents=True, exist_ok=True)

    dateien = sorted(Path(daten_ordner).glob("*.csv"))
    if not dateien:
        sys.exit(f"Keine CSV-Dateien in {daten_ordner}")
    df = pd.concat([pd.read_csv(f, dtype={"bemerkung": str}) for f in dateien],
                   ignore_index=True)
    df["bemerkung"] = df["bemerkung"].fillna("")

    # Ungültige Versuche entfernen
    df = df[df["reihe"] != "V0"]
    te = df["bemerkung"].str.contains("TE")
    print(f"Ausgeschlossen wegen Technikfehler (TE): {te.sum()} Versuche")
    df = df[~te].copy()

    # Mehrheitsklasse bestimmen
    df["ist"] = df["ist_roh"].where(df["status"] != "nicht_erkannt", "unsicher")
    df.loc[(df["status"] == "nicht_erkannt") & (df["ist_roh"] == "keine"), "ist"] = "keine"

    # Softwareversionen prüfen
    if df["git_commit"].nunique() > 1:
        print("WARNUNG: mehrere Softwarestände in den Daten:",
              df["git_commit"].unique())

    # Gruppenkennzahlen erstellen
    def je(spalten):
        return pd.DataFrame({key: kennzahlen(g)
                             for key, g in df.groupby(spalten)}).T.rename_axis(spalten)

    # Anforderungsgruppen auswählen
    df_anf = df[df["reihe"].isin(["R0", "A", "B"])]

    tabellen = {
        "gesamt": kennzahlen(df_anf).to_frame("gesamt (R0, A, B)").T,
        "je_bedingung": je(["reihe", "bedingung"]),
        "je_geste": je("soll"),
        "je_person": je("person"),
    }
    for name, t in tabellen.items():
        t.round(3).to_csv(aus / f"kennzahlen_{name}.csv")
        print(f"\n== {name} ==\n{t.round(3)}")

    # Precision und Recall
    pr = []
    for c in KLASSEN[:-1]:
        tp = ((df["soll"] == c) & (df["ist"] == c)).sum()
        fp = ((df["soll"] != c) & (df["ist"] == c)).sum()
        fn = ((df["soll"] == c) & (df["ist"] != c)).sum()
        pr.append({"klasse": c,
                   "precision": tp / (tp + fp) if tp + fp else np.nan,
                   "recall": tp / (tp + fn) if tp + fn else np.nan})
    pr = pd.DataFrame(pr).set_index("klasse")
    pr.round(3).to_csv(aus / "precision_recall.csv")
    print(f"\n== Precision/Recall ==\n{pr.round(3)}")

    # Konfusionsmatrix erstellen
    km = pd.crosstab(pd.Categorical(df["soll"], KLASSEN),
                     pd.Categorical(df["ist"], KLASSEN),
                     rownames=["Soll"], colnames=["Ist"], dropna=False)
    km.to_csv(aus / "konfusionsmatrix.csv")
    km_rel = km.div(km.sum(axis=1).replace(0, np.nan), axis=0)

    fig, ax = plt.subplots(figsize=(5, 4.5))
    ax.imshow(km_rel.fillna(0).values, cmap="Blues", vmin=0, vmax=1)
    ax.set_xticks(range(len(KLASSEN)), KLASSEN)
    ax.set_yticks(range(len(KLASSEN)), KLASSEN)
    ax.set_xlabel("Erkannte Geste (Ist)")
    ax.set_ylabel("Gezeigte Geste (Soll)")
    for i in range(len(KLASSEN)):
        for j in range(len(KLASSEN)):
            v = km.values[i, j]
            if v:
                farbe = "white" if km_rel.values[i, j] > 0.6 else "black"
                ax.text(j, i, int(v), ha="center", va="center", color=farbe)
    fig.tight_layout()
    fig.savefig(aus / "konfusionsmatrix.pdf")

    # Bedingungen vergleichen
    t = tabellen["je_bedingung"].reset_index()
    labels = t["reihe"] + ": " + t["bedingung"]
    fehler = [t["genauigkeit"] - t["ki_unten"], t["ki_oben"] - t["genauigkeit"]]
    fig, ax = plt.subplots(figsize=(7, 3.5))
    ax.bar(labels, t["genauigkeit"] * 100, yerr=np.array(fehler) * 100,
           capsize=4, color="#4C72B0")
    ax.axhline(ANFORDERUNG * 100, color="#C44E52", ls="--", label="Anforderung 85 %")
    ax.set_ylim(0, 100)
    ax.set_ylabel("Genauigkeit in %")
    ax.legend(loc="lower right")
    plt.setp(ax.get_xticklabels(), rotation=30, ha="right")
    fig.tight_layout()
    fig.savefig(aus / "genauigkeit_je_bedingung.pdf")

    # Gesamturteil berechnen
    g = tabellen["gesamt"].iloc[0]
    if g["ki_unten"] >= ANFORDERUNG:
        urteil = "erfüllt (auch untere KI-Grenze >= 85 %)"
    elif g["genauigkeit"] >= ANFORDERUNG:
        urteil = "Punktschätzer >= 85 %, aber KI reicht darunter -> nicht gesichert"
    else:
        urteil = "nicht erfüllt"
    print(f"\nAnforderung (Gesamtgenauigkeit): {g['genauigkeit']:.1%} "
          f"[{g['ki_unten']:.1%}; {g['ki_oben']:.1%}] -> {urteil}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
