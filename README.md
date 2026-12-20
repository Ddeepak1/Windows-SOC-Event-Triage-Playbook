# Windows SOC Event Log & Incident Triage Playbook

Hands-on Windows 11 VirtualBox lab documenting Windows Security audit configuration (`auditpol`), PowerShell (`Get-WinEvent`) log correlation, CSV timeline export, and SOC Level 1 incident triage.[span_10](start_span)[span_10](end_span)

---

## Covered Event IDs
* **4624 / 4625:** Successful vs. Failed Logon (`Logon Type`, `Sub Status`)[span_11](start_span)[span_11](end_span)
* **4672:** Special Privileges Assigned (`SeDebugPrivilege`)[span_12](start_span)[span_12](end_span)
* **4688:** Process Creation & parent-child relationships[span_13](start_span)[span_13](end_span)
* **4720 / 4732:** Local User Creation & Group Membership[span_14](start_span)[span_14](end_span)
* **7045:** New Service Installed[span_15](start_span)[span_15](end_span)

---

## MITRE ATT&CK Mapping
| Tactic / Technique | ID | Relevance in Lab |
| :--- | :--- | :--- |
| Valid Accounts / Brute Force | T1078 / T1110 | Correlating `4624` and `4625` logon activity[span_16](start_span)[span_16](end_span) |
| Command & Scripting Interpreter | T1059 | Reviewing `4688` PowerShell / admin execution[span_17](start_span)[span_17](end_span) |
| Account Manipulation | T1098 / T1136 | Tracking `4720` user creation and `4732` group changes[span_18](start_span)[span_18](end_span) |
| Create or Modify System Process | T1543.003 | Monitoring `7045` new service installations[span_19](start_span)[span_19](end_span) |

---

## Architecture & Execution Flow
```text
[1. Lab Environment Setup]
  Windows 11 VM & Repo Structure
        |
        v
[2. Audit Hardening]
  scripts/enable-soc-auditing.ps1 (via auditpol)
        |
        v
[3. Telemetry Simulation]
  Process 4688, Account 4720, Logon 4624/4625
        |
        v
[4. Log Extraction Engine]
  scripts/get-soc-timeline.ps1 (via Get-WinEvent)
        |
        v
[5. Timeline Artifact]
  samples/soc_triage_timeline.csv
        |
        v
[6. SOC L1 Incident Triage]
  tabletop-siem-alert-triage.md &
  Containment & Escalation
