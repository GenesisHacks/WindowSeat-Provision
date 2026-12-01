#!/bin/bash
# vast.ai provisioning script: set PROVISIONING_SCRIPT to the raw GitHub URL of this file.
# Optional env var (vast account settings): GITHUB_TOKEN = token with write access to the repo,
# so the notebook can push results back (and clone the repo if it is private).
set -euo pipefail

[ -f /venv/main/bin/activate ] && . /venv/main/bin/activate   # vastai/pytorch's Python env (the Jupyter kernel)
cd /workspace

# Env vars aren't visible inside Jupyter on vast, so store the token as a git credential now.
if [ -n "${GITHUB_TOKEN:-}" ]; then
  git config --global credential.helper store
  echo "https://x-access-token:${GITHUB_TOKEN}@github.com" > ~/.git-credentials
  chmod 600 ~/.git-credentials
fi
git config --global user.name  "WindowSeat bot"
git config --global user.email "windowseat-bot@users.noreply.github.com"

[ -d WindowSeat-Provision/.git ] || git clone https://github.com/GenesisHacks/WindowSeat-Provision
[ -d windowseat-reflection-removal/.git ] || git clone --depth 1 https://github.com/huawei-bayerlab/windowseat-reflection-removal

pip install -r windowseat-reflection-removal/requirements.txt

echo "Provisioning done. Open /workspace/WindowSeat-Provision/run.ipynb in Jupyter."
