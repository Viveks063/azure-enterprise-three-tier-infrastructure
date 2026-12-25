# Architecture
Production region: India South Central. Shared resource group and Key Vault are in Central India. VNet: 10.20.0.0/16.

| Tier | Subnet | VM private IP | SKU | Function |
|---|---|---|---|---|
| Web | 10.20.0.0/24 | 10.20.0.4 | B1s | Nginx, health monitor |
| App | 10.20.1.0/24 | 10.20.1.4 | B1ms | Flask/Gunicorn |
| DB | 10.20.2.0/24 | 10.20.2.4 | B1ms | PostgreSQL 16 |

All VMs have static private IPs, Ubuntu 24.04 and 30 GiB Standard SSD OS disks. No public IPs. Web NSG permits Internet TCP 80/443 but there is no public ingress path. App accepts web subnet TCP 8080; DB accepts app subnet TCP 5432. Explicit deny rules restrict other inbound traffic; NSGs are stateful. App subnet has Microsoft.KeyVault service endpoint. Shared vault uses selected-network access and RBAC. Nginx forwards to Gunicorn; two workers with two threads each and separate connection pools (1–5 connections per worker). No redundancy.
