# Windows SOC Event Log & Incident Triage Playbook

Hands-on Windows 11 VirtualBox lab documenting Windows Security audit configuration (`auditpol`), PowerShell (`Get-WinEvent`) log correlation, CSV timeline export, and SOC Level 1 incident triage[cite: 9, 10].

## Covered Event IDs
* **4624 / 4625:** Successful vs. Failed Logon (`Logon Type`, `Sub Status`)[cite: 9, 10]
* **4672:** Special Privileges Assigned (`SeDebugPrivilege`)[cite: 9, 10]
* **4688:** Process Creation & parent-child relationships[cite: 9, 10]
* **4720 / 4732:** Local User Creation & Group Membership[cite: 9, 10]
* **7045:** New Service Installed[cite: 9, 10]

## MITRE ATT&CK Mapping
| Tactic / Technique | ID | Relevance in Lab |
| :--- | :--- | :--- |
| Valid Accounts / Brute Force | T1078 / T1110 | Correlating `4624` and `4625` logon activity |
| Command & Scripting Interpreter | T1059 | Reviewing `4688` PowerShell / admin execution |
| Account Manipulation | T1098 / T1136 | Tracking `4720` user creation and `4732` group changes |
| Create or Modify System Process | T1543.003 | Monitoring `7045` new service installations |

## Architecture & Execution Flow
```text
[1. Lab Environment Setup]
  Windows 11 VM & Repo Structure
        │
        ▼
[2. Audit Hardening]
  scripts/enable-soc-auditing.ps1 (via auditpol)
        │
        ▼
[3. Telemetry Simulation]
  Process 4688, Account 4720, Logon 4624/4625
        │
        ▼
[4. Log Extraction Engine]
  scripts/get-soc-timeline.ps1 (via Get-WinEvent)
        │
        ▼
[5. Timeline Artifact]
  samples/soc_triage_timeline.csv
        │
        ▼
[6. SOC L1 Incident Triage]
  scenarios/tabletop-siem-alert-triage.md & Containment

