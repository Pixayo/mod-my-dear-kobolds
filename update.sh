#!/bin/bash

set -euo pipefail

MOD_NAME="$(basename "$PWD")"
DEST_DIR="/home/kaio/.local/share/Steam/steamapps/common/RimWorld/Mods/$MOD_NAME"

mkdir -p "$DEST_DIR"

rsync -va --delete \
  --exclude='.git/' \
  --exclude='.gitignore' \
  --exclude='update.sh' \
  ./ "$DEST_DIR/"