# ============================================
# Fix Metrica per VPN + WiFi
# Imposta la VPN come interfaccia prioritaria
# ============================================

Write-Host "Ricerca interfaccia VPN..." -ForegroundColor Cyan
$vpn = Get-NetIPInterface | Where-Object { $_.InterfaceAlias -like "*VPN*" -and $_.AddressFamily -eq "IPv4" }

if (-not $vpn) {
    Write-Host "❌ Nessuna interfaccia VPN trovata. Controlla che sia collegata o il nome contenga 'VPN'." -ForegroundColor Red
    exit
}

Write-Host "VPN trovata: $($vpn.InterfaceAlias)" -ForegroundColor Green
Set-NetIPInterface -InterfaceIndex $vpn.InterfaceIndex -InterfaceMetric 1
Write-Host "✔ Metrica VPN impostata a 1" -ForegroundColor Green


Write-Host "`nRicerca interfaccia Wi-Fi/Ethernet..." -ForegroundColor Cyan
$lan = Get-NetIPInterface | Where-Object {
    ($_.InterfaceAlias -like "*Wi-Fi*" -or $_.InterfaceAlias -like "*Ethernet*") -and
    $_.AddressFamily -eq "IPv4"
}

if (-not $lan) {
    Write-Host "❌ Nessuna interfaccia di rete trovata!" -ForegroundColor Red
    exit
}

foreach ($iface in $lan) {
    Set-NetIPInterface -InterfaceIndex $iface.InterfaceIndex -InterfaceMetric 50
    Write-Host "✔ Impostata metrica 50 su: $($iface.InterfaceAlias)" -ForegroundColor Green
}

Write-Host "`nMostro stato finale:" -ForegroundColor Yellow
Get-NetIPInterface | Sort-Object InterfaceMetric | Format-Table InterfaceAlias, AddressFamily, InterfaceMetric

