# VPN Auto Metric Script

Questo script consente di impostare automaticamente la *metrica dell'interfaccia* sulla VPN Windows,
in modo da rendere stabile la visibilità delle condivisioni di rete all'avvio della connessione.

## 🔧 Funzionamento

Lo script:
- rileva il nome dell'interfaccia VPN attiva
- imposta la metrica automatica su OFF
- configura una metrica manuale (es. 20) per dare priorità corretta
- mantiene tutto persistente

## 📜 Script PowerShell

Salvare il seguente file come: **set-vpn-metric.ps1**

```powershell
$vpnName = "NOME DELLA TUA VPN"
$metric = 20

# Disattiva metrica automatica
Set-NetIPInterface -InterfaceAlias $vpnName -AutomaticMetric Disabled

# Imposta la metrica manuale
Set-NetIPInterface -InterfaceAlias $vpnName -InterfaceMetric $metric

Write-Host "Metrica impostata correttamente sulla VPN: $vpnName (metric: $metric)"
```

⚠️ Sostituire **NOME DELLA TUA VPN** con il nome esatto dell'interfaccia VPN.

---

## ▶️ Eseguirlo automaticamente

È possibile aggiungere un'attività in **Utilità di pianificazione** che esegue lo script quando la VPN si connette.

---

## 📥 Download

Questo file README viene generato automaticamente. Puoi scaricarlo dal link sotto.

