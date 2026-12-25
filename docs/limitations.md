# Known limitations and future work
- Single VM per tier; no load balancer, HA, autoscaling or zone redundancy.
- No tested backup/restore, disaster recovery or measured RTO/RPO.
- Private HTTP web/app path; no public HTTPS or API authentication.
- Local monitoring every minute; no external alert delivery or independent web VM outage detection.
- Local Terraform state; no remote locking/backend workflow tested. Shared vault firewall and guest configuration not managed by Terraform.
- No automated certificate renewal, secret rotation, dependency scan or full load benchmark.
- Backend outage detection evidence incomplete; recovery verified. No claim of full production readiness.
