#!/bin/bash
# Script for setting up Nivox on user systems.

# PHASE 0 - PREPARATION

set -euo pipefail
shopt -s nullglob

# PHASE 1 - SETTING DIRS

NIVOX="$HOME/.nivox"
NIVOX_ENV="$HOME/.local/share/nivox"
NIVOX_CONF="$HOME/.config"

# PHASE 2 - TRANSFER

mkdir -p "$NIVOX"
cp -r nivoxrc/* "$NIVOX"

mkdir -p "$NIVOX_ENV"
cp -r environment/* "$NIVOX_ENV"

mkdir -p "$NIVOX_CONF"
cp -r configuration/* "$NIVOX_CONF"

# PHASE 3 - INSTALLATION
# ...
