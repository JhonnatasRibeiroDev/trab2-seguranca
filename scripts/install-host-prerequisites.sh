#!/usr/bin/env bash
# Instala os pré-requisitos do host para o laboratório VPN.
# Execute localmente: bash scripts/install-host-prerequisites.sh

set -euo pipefail

if ! command -v apt-get >/dev/null 2>&1; then
  printf '%s\n' 'Este instalador foi preparado para Ubuntu/Debian (apt-get).' >&2
  exit 1
fi

sudo apt-get update
sudo apt-get install -y virtualbox wireshark tshark wireguard-tools

printf '%s\n' 'Instalação concluída. Verificação:'
VBoxManage --version
tshark --version | head -n 1
wg --version
