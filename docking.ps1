foreach ($file in Get-ChildItem *.pdbqt) {
    if ($file.Name -ne "ndm7_limpio.pdbqt" -and $file.Name -ne "ndm1_receptor.pdbqt" -and $file.FullName -notlike "*out.pdbqt*") {
        Write-Host "Calculando Docking para: $($file.Name)..." -ForegroundColor Cyan
       .\vina.exe --config config.txt --ligand $file.FullName --out "resultados\$($file.BaseName)_out.pdbqt" > "resultados\$($file.BaseName).log"
    }
}