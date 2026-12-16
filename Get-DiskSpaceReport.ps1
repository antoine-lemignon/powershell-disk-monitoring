$Serveurs = Get-Content ".\serveurs.txt"
$rapport = @()

foreach ($srv in $serveurs) {
    $disques = Get-WmiObject Win32_LogicalDisk -ComputerName $srv -Filter "DriveType=3"
    
    foreach ($disque in $disques) {
        $rapport += [PSCustomObject]@{
            Serveur = $srv
            Lecteur = $disque.DeviceID
            TailleGo = [math]::Round($disque.Size/1GB, 2)
            LibreGo = [math]::Round($disque.FreeSpace/1GB, 2)
            PourcentLibre = [math]::Round(($disque.FreeSpace/$disque.Size)*100, 2)
        }
    }
}

$rapport | Export-Csv "rapport_disques.csv" -NoTypeInformation
$rapport | Where-Object {$_.PourcentLibre -lt 20} | Format-Table -AutoSize