# Windows SOC Event Log & Incident Triage Playbook

Hands-on Windows 11 VirtualBox lab documenting Windows Security audit configuration (`auditpol`), PowerShell (`Get-WinEvent`) log correlation, CSV timeline export, and SOC Level 1 incident triage.

---

## Covered Event IDs
* **4624 / 4625:** Successful vs. Failed Logon (`Logon Type`, `Sub Status`)
* **4672:** Special Privileges Assigned (`SeDebugPrivilege`)
* **4688:** Process Creation & parent-child relationships
* **4720 / 4732:** Local User Creation & Group Membership
* **7045:** New Service Installed

---

## MITRE ATT&CK Mapping
| Tactic / Technique | ID | Relevance in Lab |
| :--- | :--- | :--- |
| Valid Accounts / Brute Force | T1078 / T1110 | Correlating `4624` and `4625` logon activity |
| Command & Scripting Interpreter | T1059 | Reviewing `4688` PowerShell / admin execution |
| Account Manipulation | T1098 / T1136 | Tracking `4720` user creation and `4732` group changes |
| Create or Modify System Process | T1543.003 | Monitoring `7045` new service installations |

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
```

---

## Repository Contents & Artifacts
| Category | File | Description |
| :--- | :--- | :--- |
| **Walkthrough** | [lab-walkthrough.md](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/lab-walkthrough.md) | Hands-on Windows 11 VM lab steps and findings |
| **Audit Script** | [scripts/enable-soc-auditing.ps1](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/scripts/enable-soc-auditing.ps1) | Enables Windows Security audit policy (`auditpol`) |
| **Extraction Script** | [scripts/get-soc-timeline.ps1](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/scripts/get-soc-timeline.ps1) | Queries Event Logs via `Get-WinEvent` & exports CSV |
| **Timeline CSV** | [samples/soc_triage_timeline.csv](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/samples/soc_triage_timeline.csv) | Exported sample security event timeline |
| **Triage Scenario** | [scenarios/tabletop-siem-alert-triage.md](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/scenarios/tabletop-siem-alert-triage.md) | Simulated SOC L1 alert triage write-up |
| **Screenshot 1** | [screenshots/powershell-execution.png](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/screenshots/powershell-execution.png) | PowerShell audit & timeline export proof |
| **Screenshot 2** | [screenshots/csv-timeline-output.png](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/screenshots/csv-timeline-output.png) | Exported CSV timeline output proof |

---

## Lab Execution Proof

### 1. PowerShell Audit & Timeline Export
[![PowerShell Execution](screenshots/powershell-execution.png)](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/screenshots/powershell-execution.png)
*Direct file:* [screenshots/powershell-execution.png](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/screenshots/powershell-execution.png)

### 2. Exported Security Timeline (CSV)
[![CSV Timeline Output](screenshots/csv-timeline-output.png)](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/screenshots/csv-timeline-output.png)
*Direct file:* [screenshots/csv-timeline-output.png](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/screenshots/csv-timeline-output.png)

### Sample Exported Timeline Preview (`soc_triage_timeline.csv`)
| TimeCreated | Id | ProviderName | FirstLine |
| :--- | :--- | :--- | :--- |
| `11/30/2026 10:38:45 PM` | `4688` | `Microsoft-Windows-Security-Auditing` | A new process has been created. |
| `11/30/2026 10:38:45 PM` | `4672` | `Microsoft-Windows-Security-Auditing` | Special privileges assigned to new logon. |
| `11/30/2026 10:38:45 PM` | `4624` | `Microsoft-Windows-Security-Auditing` | An account was successfully logged on. |
| `11/30/2026 10:38:42 PM` | `4688` | `Microsoft-Windows-Security-Auditing` | A new process has been created. |

> View full dataset in [samples/soc_triage_timeline.csv](https://github.com/Ddeepak1/Windows-SOC-Event-Triage-Playbook/blob/main/samples/soc_triage_timeline.csv).

---

## SOC L1 Triage & Tuning Notes
* **Priority Escalation:** Flag `4625` bursts followed by `4624` (`Logon Type 3` or `10`), `4732` privileged group additions, or unexpected `7045` service installations.
* **False-Positive Tuning:** Baseline scheduled management agents, patch windows, and authorized admin workstations before opening high-severity incidents.
* **Containment Checklist:** Isolate the host if unauthorized persistence (`7045`) or privilege escalation (`4672` / `4732`) is confirmed, preserve `.evtx` + CSV exports, and rotate impacted credentials.


