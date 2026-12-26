#!/bin/sh
# Double-click this file in macOS Finder to launch the interactive Nucleus Native Desktop Demo!
cd "$(dirname "$0")" || exit 1

if [ ! -x "./nucleus" ]; then
  export PATH="$HOME/.blood/bin:$HOME/.local/blood:$PATH"
  echo "Building Nucleus native binary with Blood..."
  blood build nucleus.main -o ./nucleus || exit 1
fi

exec ./nucleus demo --reset
