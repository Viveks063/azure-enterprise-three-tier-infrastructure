# Operations runbook
## Health and logs
On web VM via Azure Run Command:
```bash
curl -fsS http://10.20.0.4/health/live
curl -fsS http://10.20.0.4/health/ready
curl -fsS http://10.20.0.4/tasks
sudo systemctl status nginx enterprise-health.timer --no-pager
sudo journalctl -u enterprise-health.service -n 20 --no-pager
sudo tail -n 20 /var/log/nginx/enterprise-api-error.log
```
On app VM: `sudo systemctl status enterprise-api --no-pager` and `sudo journalctl -u enterprise-api -n 50 --no-pager`. On DB VM: `sudo pg_lsclusters` and `sudo pg_isready -h 10.20.2.4 -p 5432`. A 502 suggests proxy/backend connectivity; a readiness 503 suggests application dependency failure. Inspect before restarting. Avoid printing secrets.

## Start and stop
From authenticated local Azure CLI, start DB first, then app, then web using `az vm start -g rg-enterprise-infra -n VM_NAME`; verify each tier before proceeding. Names: vm-prod-db-01, vm-prod-app-01, vm-prod-web-01. For lab shutdown deallocate web, app, DB using `az vm deallocate -g rg-enterprise-infra -n VM_NAME`. Verify power states using `az vm list -g rg-enterprise-infra -d -o table`. Disk and retained-resource costs continue. Deallocation is not a backup.
