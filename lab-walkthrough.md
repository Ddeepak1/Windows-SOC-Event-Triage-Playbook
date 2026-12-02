# Hands-On VM Lab Walkthrough

## 1. Audit Policy Setup
Enabled Logon, Process Creation, and User Account Management auditing using `auditpol`.

## 2. Authentication Triage (4625 vs. 4624)
Tested failed logon (`Logon Type 2`, `0xC000006A`) followed by successful logon -> classified as benign user typo.

## 3. Process & Privilege Telemetry (4672 & 4688)
Checked privilege assignment (`4672`) and parent-child process creation (`powershell.exe` -> `notepad.exe`).

## 4. Account Lifecycle (4720)
Created and deleted temporary test account `soc_test_user` to verify account creation logging.

## 5. Timeline & CSV Export
Filtered events with `Get-WinEvent` and exported timeline to `soc_triage_timeline.csv`.
