# Simulated Tabletop Triage Exercise

Note: Simulated SOC Level 1 log-analysis scenario for practicing triage and containment.

## Alert Sequence
- `02:14:05 AM` (4625): 18 failed network logons (`Logon Type 3`, `0xC000006A`) on `admin_backup` from `192.168.1.45`
- `02:14:48 AM` (4624): Successful network logon to `admin_backup` from `192.168.1.45`
- `02:15:02 AM` (4672): Special privileges (`SeDebugPrivilege`) assigned
- `02:15:15 AM` (4688): `cmd.exe` -> `powershell.exe -enc ...`
- `02:15:30 AM` (4720 / 4732): Account `svc_update` created and added to local `Administrators`

## Verdict & Response
- **Verdict:** True Positive (brute-force + encoded PowerShell + persistence)
- **Actions:** Isolate host, disable `svc_update` and `admin_backup`, investigate `192.168.1.45`, and preserve logs.
