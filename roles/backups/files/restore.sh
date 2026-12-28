#!/usr/bin/env bash
# Usage: restore.sh <archive> <destination>
set -euo pipefail
[[ $# -eq 2 ]] || {
  echo "Usage: $0 <archive> <destination>" >&2; exit 1
}
archive=$(realpath "$1")
(cd "$(dirname "$archive")" && sha256sum -c "$(basename "$archive").sha256")
mkdir -p "$2"
tar -xzf "$archive" -C "$2"
echo "Restored into $2"
