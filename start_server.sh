#!/usr/bin/env bash
set -euo pipefail

cd /workspaces/Liver-server
./start_playit.sh

cd /workspaces/Liver-server/servidor_minecraft
java -Xms2G -Xmx12G -jar vanilla.jar nogui
