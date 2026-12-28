# Troubleshooting

## Syntax check fails on site.yml
- **Symptom:** `--syntax-check` stops at line 3.
- **Error:** `YAML parsing failed: While parsing a block collection did not find expected '-' indicator.`
- **Cause:** `hosts` was indented 1 space instead of 2.
- **Fix:** aligned the play's keys with `name`.

## Work committed on main instead of a branch
- **Symptom:** pushing `feat/users` failed.
- **Error:** `error: src refspec feat/users does not match any`
- **Cause:** the branch was never created, so the commit was on `main`.
- **Fix:** `git switch -c feat/users`, then `git branch -f main origin/main`.

## Package install hangs
- **Symptom:** the fail2ban task did not finish.
- **Error:** `Resolving timed out after 15001 milliseconds` (from `curl` on the server)
- **Cause:** DNS lookups from the VM failed. UFW on the laptop had no rules for `virbr0`, which was the likely reason.
- **Fix:** on the laptop, `sudo ufw allow in on virbr0 to any port 53`, `sudo ufw route allow in on virbr0`, `sudo ufw reload`.

## Password login still works after hardening
- **Symptom:** `ssh -o PubkeyAuthentication=no` still asked for a password and logged in.
- **Error:** none.
- **Cause:** the play stopped before the handler restarted SSH.
- **Fix:** `ansible servers -b -K -m service -a "name=ssh state=restarted"`

## Ansible cannot connect
- **Symptom:** `UNREACHABLE` while gathering facts.
- **Error:** `ssh_askpass: exec(/usr/lib/ssh/ssh-askpass): No such file or directory` and `Permission denied (publickey)`
- **Cause:** the SSH key was not loaded in that terminal.
- **Fix:** `eval (ssh-agent -c)`, then `ssh-add ~/.ssh/ansible_lab`.

## Fetching backups fails on one server
- **Symptom:** `fetch-backups.yml` failed on srv02.
- **Error:** `No last item, sequence was empty.`
- **Cause:** no backup had been created on srv02 yet.
- **Fix:** `ansible srv02 -b -K -m command -a "systemctl start server-backup.service"`

## GitHub Actions fails but the laptop works
- **Symptom:** both Lint checks failed.
- **Error:** `The role 'backups' was not found`
- **Cause:** `backups/` in `.gitignore` also ignored `roles/backups/`.
- **Fix:** changed it to `/backups/`, then committed the role.
