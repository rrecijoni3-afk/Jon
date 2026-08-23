# 🚀 Advanced Local DevOps Release Platform

![Build Status](https://img.shields.io/badge/Jenkins-Passed-brightgreen?style=for-the-badge&logo=jenkins)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Kind-blue?style=for-the-badge&logo=kubernetes)
![Terraform](https://img.shields.io/badge/Terraform-1.5+-purple?style=for-the-badge&logo=terraform)
![Ansible](https://img.shields.io/badge/Ansible-Automated-red?style=for-the-badge&logo=ansible)
![Security](https://img.shields.io/badge/Trivy%2FSyft-Scanned-success?style=for-the-badge&logo=aquasec)

Platformë e plotë CI/CD dhe Infrastructure-as-Code (IaC) e ekzekutuar 100% në kushte lokale pa kosto cloud.

## 🏗️ Arkitektura e Platformës

```text
  [ Developer Push ]
          │
          ▼
  [ Jenkins Pipeline ] ──(SBOM & Trivy Scan)──► [ Local Registry:5001 ]
          │                                              │
          ├──────────────────────────────────────────────┘
          ▼
  [ Kubernetes Cluster (Kind) ]
     ├── Namespace: dev
     │    ├── API (Canary Strategy)
     │    ├── Worker
     │    └── Postgres (NetworkPolicy Protected)
     └── Namespace: monitoring
          ├── Prometheus (Metrics)
          └── Grafana (Dashboards)
