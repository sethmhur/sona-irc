#!/usr/bin/env bash
# Test sona-irc from this folder:
#   ./run.sh              open the window
#   ./run.sh --self-test  built-in checks, no window needed
# Anything you add is passed on to the program.
cd "$(dirname "$0")"
if [ -x result/bin/sona-irc ]; then
  exec result/bin/sona-irc "$@"
fi
if ! python3 -c "import gi" 2>/dev/null; then
  echo "sona-irc needs Python's GTK bindings. On Sona, run: nix build; then ./run.sh again."
  exit 1
fi
exec python3 sona-irc "$@"
