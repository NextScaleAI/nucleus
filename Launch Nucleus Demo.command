#!/bin/sh
# Double-click this file in macOS Finder to launch the interactive Nucleus Demo Cockpit!
cd "$(dirname "$0")" || exit 1

# Resize Terminal window to 120 columns x 34 rows for crisp video recording
printf '\033[8;34;120t'
clear

if [ ! -x "./nucleus" ]; then
  export PATH="$HOME/.blood/bin:$PATH"
  echo "Building Nucleus native binary with Blood..."
  blood build nucleus.main -o ./nucleus || exit 1
fi

exec ./nucleus demo --reset
