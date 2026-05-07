foreach ($file in Get-ChildItem *.pdbqt) {
    if ($file.Name -ne "ndm7_limpio.pdbqt" -and $file.Name -ne "kpc2_limpio.pdbqt" -and $file.FullName -notlike "*out.pdbqt*") {
        Write-Host "Calculando KPC-2 para: $($file.Name)..." -ForegroundColor Magenta
        .\vina.exe --config config_kpc.txt --ligand $file.FullName --out "resultados_kpc\$($file.BaseName)_out.pdbqt" > "resultados_kpc\$($file.BaseName).log"
    }
}