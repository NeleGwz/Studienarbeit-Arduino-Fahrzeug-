$stamp = Get-Date -Format "dd.MM.yyyy-HH.mm.ss"
$outputDir = Join-Path -Path (Get-Location) -ChildPath "thesis\Versionen"
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
$outputFile = Join-Path -Path $outputDir -ChildPath ("Studienarbeit-Version-" + $stamp + ".pdf")

Write-Host "Erzeuge PDF: $outputFile"
typst compile ".\thesis\main.typ" $outputFile

Write-Host "Fertig."
