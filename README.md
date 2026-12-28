# Linux server automation

An Ansible project that configures two Ubuntu Server VMs over SSH from a CachyOS laptop.

## What it does

- **users:** creates accounts, installs an SSH key and gives sudo to admins only
- **hardening:** disables root and password login over SSH and installs fail2ban
- **firewall:** enables UFW, denies incoming traffic and allows SSH
- **updates:** upgrades packages and turns on automatic security updates
- **backups:** backs up `/etc` and `/home` daily, keeps about a week, and includes a restore script

GitHub Actions runs a syntax check and `ansible-lint` on every push and pull request.

## Machines

| Machine | Role | OS | IP |
|---|---|---|---|
| Laptop | control node | CachyOS | 192.168.122.1 |
| srv01 | managed server | Ubuntu Server 26.04 LTS | 192.168.122.11 |
| srv02 | managed server | Ubuntu Server 26.04 LTS | 192.168.122.12 |

## How to run it

You need Ansible, an `ops` user with sudo on each server, and the key `~/.ssh/ansible_lab` copied to them. The commands are for fish.

```fish
eval (ssh-agent -c)
ssh-add ~/.ssh/ansible_lab
ansible all -m ping
ansible-playbook site.yml -K
ansible-playbook fetch-backups.yml -K
```

## What I tested

- UFW is active on both servers with only port 22 allowed in
- A backup made on srv01 passed its checksum, and the restored `/etc/hostname` matched the original
- The GitHub Actions checks pass
- SSH login without a key is refused
- A repeat run of the playbook reports `changed=0`

Screenshots are in [`screenshots/`](screenshots/). Problems I hit are in [`docs/troubleshooting.md`](docs/troubleshooting.md).

## Screenshots

### Idempotent run

![Idempotent run](screenshots/zerochanges.png)

### Password login refused

![Password login refused](screenshots/permissiondenied.png)

### Firewall status

![Firewall status](screenshots/ufw-status.png)

### Restore test

![Restore test](screenshots/restore-test.png)

### GitHub Actions

![GitHub Actions](screenshots/actions-green.png)

## Limits

- Tested on local lab VMs only
- One SSH key is shared by all accounts
- Admins have passwordless sudo
- Backups are not encrypted, and they stay on the server until fetched
- Setting `admin: false` later does not remove an existing sudo file
