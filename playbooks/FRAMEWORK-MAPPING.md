# Incident Response Framework Mapping

## Standard & Lifecycle
- **Primary Standard:** NIST SP 800-61 Rev. 2 (Computer Security Incident Handling Guide)
- **Operational Lifecycle:** SANS PICERL (Preparation, Identification, Containment, Eradication, Recovery, Lessons Learned)

## Mapping Table

| SANS PICERL Phase | NIST SP 800-61r2 Phase | Playbook YAML Key | Objective |
| :--- | :--- | :--- | :--- |
| Preparation | Preparation (3.2) | `preparation` | Establish roles, tools, contact lists, and logging baselines before an incident. |
| Identification | Detection & Analysis (3.3) | `identification` | Validate alerts, triage scope, collect initial evidence, and assign severity. |
| Containment | Containment, Eradication & Recovery (3.4.1) | `containment` | Isolate affected hosts/accounts and stop lateral movement. |
| Eradication | Containment, Eradication & Recovery (3.4.2) | `eradication` | Remove malware, revoke compromised creds, patch root cause. |
| Recovery | Containment, Eradication & Recovery (3.4.3) | `recovery` | Restore systems from known-good state and monitor for recurrence. |
| Lessons Learned | Post-Incident Activity (3.5) | `lessons_learned` | Document timeline, root cause, gaps, and update playbook/detections. |

## Evidence & Hashing Rule
- Every phase requires SHA256 hashing of artifact files (YAML excerpts, logs, `.eml`, simulation outputs) at capture time.
- Screenshots are hashed once in the final manifest to avoid circular hashing.

## Escalation Severity Model
- **P1 (Critical):** Active ransomware, confirmed domain admin compromise, data exfiltration.
- **P2 (High):** Confirmed malware on endpoint, multiple compromised accounts.
- **P3 (Medium):** Phishing email reported, single credential exposure with no confirmed use.
- **P4 (Low):** Suspicious but unconfirmed alert / cloud config drift.
