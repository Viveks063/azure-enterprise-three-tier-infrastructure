# Security controls
- Network segmentation and negative connectivity tests; no public VM IPs.
- App VM system-assigned identity has Key Vault Secrets User scoped to one secret. Temporary DB identity and access removed after bootstrap. Secret value is not in Terraform configuration.
- PostgreSQL SCRAM authentication, hostssl restricted to app IP, least-privilege CRUD role, no schema CREATE or table DROP. TLS minimum 1.2; TLS 1.3 and verify-full tested, hostname mismatch rejected. Private CA key kept outside VMs; renewal remains manual.
- Dedicated non-login application account; root-owned code and dependencies. systemd NoNewPrivileges, empty capability sets, RestrictSUIDSGID, ProtectSystem=strict, ProtectHome, PrivateTmp, kernel protections, PrivateDevices and restricted address families. Runtime socket in /run/enterprise-api. MemoryHigh=256M, MemoryMax=512M, TasksMax=64. Security exposure score changed from 9.2 to 4.1; this is a systemd heuristic, not a vulnerability assessment.
- Nginx request limit 10r/s with burst 20, body limit 1 MiB, security headers and bounded proxy timeouts. Parameterized SQL and input validation.
- No public HTTPS, API authentication, automatic rotation or dependency vulnerability audit yet. Managed identity is VM-scoped, not Linux-user-scoped.
