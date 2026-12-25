# Incident and failure test record
| Scenario | Observed outcome | Recovery / evidence |
|---|---|---|
| Gunicorn master killed | Service restarted | PID 30234 to 30349; readiness healthy |
| DB outage | Live 200; ready/tasks 503; monitor failed | Ready/tasks restored; worker PIDs unchanged |
| Backend service outage | Outage detection logs not supplied | Final end-to-end recovery and monitor success verified |
| Isolated memory exhaustion | 64 MiB cgroup limit triggered OOM kill | Production service unaffected |
| Isolated task exhaustion | TasksMax=8 prevented additional thread | Production service unaffected |
| Nginx initial reload | Immediate health request 404 | Later requests 200; reload timing suspected, not proven |

DB failure monitoring: last observed failure 18:28:50 UTC and first success 18:29:48 UTC on Dec 25, 2026. This 58-second observation interval is not an exact recovery time. Whether manual recovery or safety timer restored the DB is unverified. No production SLA or RTO/RPO claim.
