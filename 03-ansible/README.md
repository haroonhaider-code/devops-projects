# 03 — Ansible Configuration Management

[← All projects](../README.md)

Use Ansible to configure Linux web servers the same way every time:
install Nginx, deploy a static site, and restart the service only when
the configuration changes.

## Files

- `playbook.yml` — installs Nginx, deploys the site, enables the service.
- `inventory.ini` — example inventory (replace the hostnames/IPs).

## Prerequisites

- Ansible on your control machine
- One or more Ubuntu/Debian target hosts reachable over SSH with keys
- Sudo access on the targets

## Run it

```bash
# Check connectivity first
ansible -i inventory.ini webservers -m ping

# Apply the playbook
ansible-playbook -i inventory.ini playbook.yml
```

## What I learned

- Idempotency is the whole point: running the playbook twice should
  report no changes the second time.
- Handlers keep restarts minimal — Nginx reloads only when config or
  content actually changes.
- Keep the inventory in Git, but keep passwords/keys out of it; use SSH
  keys and Ansible Vault for secrets.
