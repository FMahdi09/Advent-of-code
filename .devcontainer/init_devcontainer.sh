#!/bin/bash

set -e

echo "Setting ownership for Claude Code config..."
sudo chown -R vscode:vscode /home/vscode/.claude

echo "Installing required dotnet sdk version"
DOTNET_INSTALL_SCRIPT="$(mktemp)"
curl -sSL https://dot.net/v1/dotnet-install.sh -o "$DOTNET_INSTALL_SCRIPT"
bash "$DOTNET_INSTALL_SCRIPT" --jsonfile global.json
rm -f "$DOTNET_INSTALL_SCRIPT"

export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$DOTNET_ROOT:$PATH"

if ! grep -q 'DOTNET_ROOT="$HOME/.dotnet"' /home/vscode/.bashrc 2>/dev/null; then
  cat >> /home/vscode/.bashrc <<'EOT'

# .NET
export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$DOTNET_ROOT:$PATH"
EOT
fi

echo "Installing Neovim v0.12.6"
curl -LO https://github.com/neovim/neovim/releases/download/v0.12.6/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo rm -rf nvim-linux-x86_64.tar.gz

if ! grep -q '/opt/nvim-linux-x86_64/bin' /home/vscode/.bashrc 2>/dev/null; then
  cat >> /home/vscode/.bashrc <<'EOT'

# Neovim
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
EOT
fi

echo "Installing Neovim dependencies"
sudo apt update
sudo apt install -y software-properties-common
sudo add-apt-repository -y universe
sudo apt install -y ripgrep fd-find xclip

sudo bash -c 'cat > /etc/default/locale' <<EOT
LANG=en_GB.UTF-8
EOT
