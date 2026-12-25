# Enterprise Three-Tier Infrastructure on Azure

A hands-on production-oriented DevOps lab: private Linux VMs, segmented networking, PostgreSQL TLS, managed identity, hardened Flask/Gunicorn, Nginx, monitoring and brownfield Terraform adoption.

```mermaid
flowchart LR
 W[Nginx web VM] -->|HTTP 8080| A[Flask / Gunicorn app VM]
 A -->|PostgreSQL TLS 5432| D[PostgreSQL VM]
 A -->|Managed identity / HTTPS| K[Azure Key Vault]
 M[systemd health timer] --> W
```

## Results
- CRUD and persistence verified through Nginx; oversized requests rejected with 413 and burst traffic with 429.
- Database outage: liveness 200, readiness and tasks 503; recovery verified.
- Gunicorn crash recovery verified; controlled memory and task exhaustion tested in isolated services.
- Terraform: 17 existing resources adopted; subsequent plan reported no changes, exit code 0.
- Post-migration liveness, readiness, tasks and monitoring all passed.

## Documentation
- [Architecture](docs/architecture.md)
- [Security](docs/security.md)
- [Incident RCA](docs/incident-rca.md)
- [Operations runbook](docs/runbook.md)
- [Terraform migration](docs/terraform.md)
- [Limitations](docs/limitations.md)

This is a private lab, not a public production service or an independently audited deployment. Terraform adopts existing infrastructure; it does not provision the guest application stack.
