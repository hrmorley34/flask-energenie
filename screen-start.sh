#!/bin/sh
cd "$(dirname "$0")" || { echo "Can't find directory."; exit 1; }

exec screen -dmS energenie bash -lic '
  echo "> ./start.sh"
  ./start.sh
  echo "> Starting shell."
  exec bash -i
'
