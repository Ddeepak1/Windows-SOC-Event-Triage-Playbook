param(
    [int]$HoursBack = 24,
    [string]$OutputPath = "$env:USERPROFILE\Desktop\soc_triage_timeline.csv"
)

$StartTime = (Get-Date).AddHours(-$HoursBack)
$TargetIds = 4624, 4625, 4672, 4688, 4720, 4732

Write-Host "[*] Querying Security log for the last $HoursBack hour(s)..." -ForegroundColor Cyan

try {
    $Events = Get-WinEvent -FilterHashtable @{
        LogName   = 'Security'
        Id        = $TargetIds
        StartTime = $StartTime
    } -ErrorAction Stop | Select-Object `
        TimeCreated,
        Id,
        ProviderName,
        @{Name = 'FirstLine'; Expression = { ($_.Message -split "`n")[0].Trim() }}

    $Events | Export-Csv -Path $OutputPath -NoTypeInformation
    Write-Host "[+] Exported $($Events.Count) events to $OutputPath" -ForegroundColor Green
}
catch [System.Exception] {
    if ($_.Exception.Message -match "No events were found") {
        Write-Host "[!] No matching Security events found in the last $HoursBack hour(s)." -ForegroundColor Yellow
    } else {
        Write-Host "[X] Error reading Security log (Run PowerShell as Administrator): $($_.Exception.Message)" -ForegroundColor Red
    }
}
