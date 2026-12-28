#!/usr/bin/env bash
set -euo pipefail
umask 077
dir=/var/backups/server
mkdir -p "$dir"
file="backup_$(date +%F_%H%M%S).tar.gz"
tar -czf "$dir/$file" -C / etc home
cd "$dir"
sha256sum "$file" >"$file.sha256"
find "$dir" -name 'backup_*' -mtime +7 -delete
echo "Backup written: $dir/$file"
