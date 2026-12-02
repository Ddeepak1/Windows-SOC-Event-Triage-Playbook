# Windows SOC Event Log & Incident Triage Playbook

Hands-on Windows 11 VirtualBox lab documenting Windows Security audit configuration (`auditpol`), PowerShell (`Get-WinEvent`) log correlation, CSV timeline export, and SOC Level 1 incident triage.

## Covered Event IDs
- **4624 / 4625:** Successful vs. Failed Logon (`Logon Type`, `Sub Status`)
- **4672:** Special Privileges Assigned (`SeDebugPrivilege`)
- **4688:** Process Creation & parent-child relationships
- **4720 / 4732:** Local User Creation & Group Membership
- **7045:** New Service Installed

## Architecture & Execution Flow

```mermaid
flowchart TD
    A[1. Lab Environment Setup<br/>Windows 11 VM & Repo Structure] --> B[2. Audit Hardening<br/>enable-soc-auditing.ps1 via auditpol]
    B --> C[3. Telemetry Simulation<br/>Process 4688, Account 4720, Logon 4624/4625]
    C --> D[4. Log Extraction Engine<br/>get-soc-timeline.ps1 via Get-WinEvent]
    D --> E[5. Timeline Artifact<br/>samples/soc_triage_timeline.csv]
    E --> F[6. SOC L1 Incident Triage<br/>tabletop-siem-alert-triage.md & Containment]
```
## Contents
- `lab-walkthrough.md` - Hands-on Windows 11 VM lab steps and findings
- `scripts/enable-soc-auditing.ps1` - Audit policy setup script
- `scripts/get-soc-timeline.ps1` - Timeline query and CSV export script
- `samples/soc_triage_timeline.csv` - Sample exported timeline CSV
- `scenarios/tabletop-siem-alert-triage.md` - Simulated SOC L1 alert triage write-up

## Lab Execution Proof

### PowerShell Audit & Timeline Export
![PowerShell Audit and Timeline Export](screenshots/powershell-execution.png)

### Exported Security Timeline (CSV)
![Exported CSV Timeline](screenshots/csv-timeline-output.png)

