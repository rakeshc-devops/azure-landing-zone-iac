# 🏗️ Azure Enterprise Landing Zone — Modular Terraform IaC

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6.0-7B42BC?style=for-the-badge&logo=terraform)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure)
![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

Production-ready, modular Terraform Infrastructure-as-Code (IaC) implementing an **Enterprise Azure Landing Zone** with Management Group hierarchy (`HumanaMG`), Hub-and-Spoke hybrid networking (`Virtual NetworkHub` + `OnPrem Network`), and a globally load-balanced **3-Tier Application Architecture** (`Azure Front Door` + `Application Gateway` + `Internal Load Balancer`).

---

## 🏛️ Architecture Overview

```mermaid
graph TD
    TRG["Tenant Root Group"] --> HMG["HumanaMG"]
    HMG --> PMG["PlatformMG"]
    HMG --> LZMG["LandingZoneMG"]

    PMG --> ID["Identity (Entra ID)"]
    PMG --> MGMT["Management (Azure Monitor)"]
    PMG --> CONN["Connectivity (Virtual NetworkHub)"]

    CONN --> FW["Azure Firewall"]
    CONN --> BAS["Azure Bastion"]
    CONN --> VPN["VPN Gateway <--> OnPrem Network"]

    LZMG --> NP["NonProd"]
    LZMG --> PR["Prod"]

    NP --> DEV["dev (Dev Spoke VNet)"]
    NP --> TST["tst (Test Spoke VNet)"]
    NP --> QA["qa (QASpokeVnet)"]
    PR --> P1["prod1 (ProdVnet1)"]
    PR --> P2["prod2 (ProdVnet2)"]
```

---

## 📁 Repository Structure

```text
azure-landing-zone-iac/
├── modules/
│   ├── management-groups/
│   │   └── main.tf          # Tenant Root -> HumanaMG -> PlatformMG & LandingZoneMG
│   ├── hub-network/
│   │   └── main.tf          # Virtual NetworkHub, Azure Firewall, Bastion, VPN Gateway
│   └── spoke-3tier/
│       └── main.tf          # 3-Tier VNet (frontend, backend, database), AppGW, ILB
├── environments/
│   ├── dev/
│   │   └── terraform.tfvars.example
│   ├── uat/
│   │   └── terraform.tfvars.example
│   └── prod/
│       ├── main.tf
│       └── terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

---

## 🚀 Quick Start

```bash
# 1. Navigate to target environment
cd environments/prod

# 2. Copy example variables and populate values (never commit real .tfvars)
cp terraform.tfvars.example terraform.tfvars

# 3. Initialize, validate, and plan
terraform init
terraform validate
terraform plan -out=tfplan

# 4. Apply infrastructure
terraform apply tfplan
```
