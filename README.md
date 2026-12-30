# P02 — Incident Response Playbook

A version-controlled, machine-readable Incident Response (IR) playbook covering five core SOC scenarios, aligned to **NIST SP 800-61r2** and the **SANS PICERL** lifecycle.

## Contents
- `playbooks/playbook.yml` — 5 scenario playbooks (multi-document YAML, validated with `yamllint` + schema checks)
  - `PB-01-001` Phishing Email Analysis (P3)
  - `PB-02-002` Compromised Credentials (P2)
  - `PB-03-003` Ransomware Detection & Containment (P1)
  - `PB-04-004` Malware on Endpoint (P2)
  - `PB-05-005` Cloud Misconfiguration / Unauthorized Access (P2)
- `playbooks/FRAMEWORK-MAPPING.md` — NIST SP 800-61r2 ↔ SANS PICERL mapping
- `playbooks/framework-diagram.mmd` — Mermaid lifecycle diagram
- `playbooks/template.yml` — reusable schema template
- `simulations/` — synthetic `.eml` (phishing header validation) and controlled ransomware encryption/restore script
- `P0-P5 Evidence/` — phase-by-phase text evidence and SHA256 hash manifests
- `.yamllint` — YAML lint configuration (line-length 160, document-start required)

## Validation Summary
- `yamllint playbooks/playbook.yml` → exit code `0` (0 errors, 0 warnings)
- Schema check → 5 documents, 5 unique IDs, all required top-level keys, all 6 PICERL phases with `id`/`action`/`evidence`, `SHA256` evidence requirement
- Phishing `.eml` simulation → SPF/DKIM/DMARC fail, defanged URL, IOCs extracted (`PB-01` ID-PH-01/02)
- Ransomware simulation → 4 dummy files encrypted (`*.txt.locked`), restore integrity **PASS**, confined to `/tmp/p02_sim` and cleaned up

## Phase Tags
- `p0-complete` — environment, repo skeleton, first hash manifest
- `p1-complete` — NIST/PICERL mapping, YAML schema template, diagram
- `p2-complete` — all 5 scenario playbooks drafted and validated
- `p3-complete` — schema validation + two simulated executions

## Framework
- NIST SP 800-61 Rev. 2 (Computer Security Incident Handling Guide)
- SANS PICERL: Preparation → Identification → Containment → Eradication → Recovery → Lessons Learned
