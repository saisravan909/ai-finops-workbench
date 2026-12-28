
# AI FinOps & Runtime Governance Workbench

[![CI](https://img.shields.io/github/actions/workflow/status/saisravan909/ai-finops-workbench/ci.yml?branch=main&style=flat-square&label=CI%20Pipeline)](https://github.com/saisravan909/ai-finops-workbench/actions)
[![Pages Demo](https://img.shields.io/badge/Live%20Demo-GitHub%20Pages-0F766E?style=flat-square)](https://saisravan909.github.io/ai-finops-workbench/demo/)
[![OPA Policy](https://img.shields.io/badge/OPA%20Rego-v1.0-41566A?style=flat-square&logo=openpolicyagent&logoColor=white)](policies/ai_finops_gate.rego)
[![FinOps FOCUS](https://img.shields.io/badge/FinOps-FOCUS%20v1.0+-0E7490?style=flat-square)](schemas/focus_mapping.csv)
[![IEEE Cloud Summit 2027](https://img.shields.io/badge/IEEE%20Cloud%20Summit-2027%20Track%204-1E3A5F?style=flat-square)](paper/main.tex)
[![License: MIT](https://img.shields.io/badge/License-MIT-334155?style=flat-square)](LICENSE)

An open-source, zero-local-dependency reference repository for **AI unit economics, FOCUS-aligned dual-line FinOps accounting, energy/carbon telemetry, and OPA/Rego v1.0 runtime governance**. Built for browser-first GitHub workflows, automated GitHub Actions verification, and live IEEE conference demonstrations using strictly synthetic benchmark data.

## Live Demo & Artifacts

* **Interactive Playground (GitHub Pages):** [https://saisravan909.github.io/ai-finops-workbench/demo/](https://saisravan909.github.io/ai-finops-workbench/demo/)
* **Offline Backup:** Open `demo/index.html` directly in a browser tab during conference Q&A.
* **CI Verification:** Inspect the **Actions** tab for `opa check`, `opa eval --metrics`, and CSV/schema validation.
* **IEEE Manuscript Source:** `paper/main.tex` (swap in the full 6-page `IEEEtran` source before HotCRP submission).

## Architecture Overview

```mermaid
flowchart LR
    Client["Client / AI Agent<br/>Task, SLA, Step Count"] --> Gateway["API Gateway & Router<br/>Prefix-Cache & Token Meter"]
    Gateway --> Gate["OPA / Rego v1.0 Gate<br/>K_gate = 10, SLA, Budget"]
    Gate -->|"K > 10"| HITL["HITL Escalation Queue<br/>C_human = $4.50"]
    Gate -->|"SLA >= 1h"| Batch["Async Batch Queue<br/>50% Discount"]
    Gate -->|"Low Risk"| Small["Small Model Tier (A)"]
    Gate -->|"High Stakes"| Frontier["Frontier Model Tier (C)"]
    Batch --> OTel["OpenTelemetry Meter<br/>Tokens, Wh, Latency"]
    Small --> OTel
    Frontier --> OTel
    HITL --> OTel
    OTel --> Ledger["Dual-Line FinOps Ledger<br/>Gross vs. Net + FOCUS"]
    Ledger --> Dashboard["Chargeback & Demo UI<br/>demo/index.html"]
```

## Key Framework Highlights

* **Burdened Unit Economics:** Evaluates cost per completed task ($C_{\text{task,burdened}}$) including first-pass success rates ($S_{\text{rate}}$) and human-in-the-loop (HITL) remediation penalties ($C_{\text{human}} = \$4.50$).
* **Dual-Line FOCUS v1.0+ Ledger:** Reconciles Gross list spend against Effective net spend across tokens, prefix/KV-cache hits, batch discounts, tool calls, and HITL escalations.
* **Sustainability & PAR Sensitivity:** Tracks Wh/task and $g\text{CO}_2\text{e}$ alongside Peak-to-Average Ratio (PAR) utilization trade-offs.
* **Executable Guardrails:** Enforces step-count circuit breakers ($K_{\text{gate}} = 10$), batch decoupling, and 90% quarterly soft-caps in `policies/ai_finops_gate.rego`.
* **Browser-Ready Demo:** Includes a self-contained, light-mode interactive playground at `demo/index.html` with zero backend or local runtime dependencies.

## Repository Layout

```text
.
|-- .github/workflows/ci.yml        # Automated OPA check, metrics, CSV & LaTeX validation
|-- policies/
|   |-- ai_finops_gate.rego         # Syntax-valid OPA/Rego v1.0 policy gate
|   `-- sample_inputs.json          # Deterministic test payloads for gate evaluation
|-- data/
|   |-- tco_baseline.csv            # Annualized dual-line TCO breakdown (Table I)
|   |-- agent_models.csv            # Model tier comparison & HITL penalty (Table II)
|   |-- par_scenarios.csv           # PAR hosting trade-offs (Table III)
|   |-- energy_carbon.csv           # Energy & carbon intensity (Table IV)
|   `-- chargeback_ledger.csv       # Quarterly cross-team chargeback (Table V)
|-- schemas/
|   `-- focus_mapping.csv           # FOCUS v1.0+ billing column mapping (Table VI)
|-- demo/
|   `-- index.html                  # Offline-safe interactive conference playground
|-- paper/
|   `-- main.tex                    # IEEEtran double-column manuscript
|-- LICENSE                         # MIT License
`-- README.md
```

## Browser-Only Setup 

1. Create a new public repository on GitHub (for example, `ai-finops-workbench`) and choose **Add a README file** or upload files via **Add file > Upload files**.
2. Drag and drop the contents of this archive into the repository root (keeping folder paths intact).
3. Open the **Actions** tab in GitHub to inspect `ci.yml` executing `opa check`, `opa eval`, CSV integrity checks, and LaTeX syntax verification.
4. Enable **GitHub Pages** (`Settings > Pages > Deploy from a branch > main / (root)`) to serve `demo/index.html` for live conference Q&A, while keeping a local browser tab open as an offline backup.

## Demo Runbook 

* **Scenario A (Runaway Agent):** Set `workload_type = "agent"` and `agent_step_count = 14` to demonstrate `escalate_hitl` at $K_{\text{gate}} = 10$.
* **Scenario B (Batch Arbitrage):** Set `sla_latency_ms = 3600000` to show `route_batch_queue` and the 50% discount / higher utilization path.
* **Scenario C (Budget Soft-Cap):** Set spend to 92% of quarterly budget on a non-critical task to trigger `throttle_or_downgrade_model_b`.

## Governance, Ethics & Attribution

* **Independent Representation:** Prepared in an independent researcher and open-source practitioner capacity using strictly synthetic benchmark datasets; no proprietary or agency data is included.
* **Co-Architects:** Sai Sravan Cherukuri and Sai Saketh Cherukuri.
