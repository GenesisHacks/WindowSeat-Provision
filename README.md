# WindowSeat-Provision

Runs [WindowSeat](https://github.com/huawei-bayerlab/windowseat-reflection-removal) reflection removal on vast.ai
for the photos in `images/`, and pushes the results to `noglare/`.

## One-time setup

1. GitHub → Settings → Developer settings → Fine-grained tokens: create a token for this repo with
   **Contents: Read and write**.
2. vast.ai → Account → Environment Variables: add `GITHUB_TOKEN` = that token.

## Each run

1. Rent a GPU with **at least 24 GB of VRAM** (RTX 3090/4090, A5000, L40…) and **at least 100 GB of disk**.
2. Use the **PyTorch (Vast)** template, and add the environment variable
   `PROVISIONING_SCRIPT` = `https://raw.githubusercontent.com/GenesisHacks/WindowSeat-Provision/main/provision.sh`
3. When the instance is up, open Jupyter and wait for provisioning to finish
   (`/workspace/WindowSeat-Provision` appears once it's cloned; the pip install takes a few more minutes).
4. Open `WindowSeat-Provision/run.ipynb` and run all cells.
5. Destroy the instance when it's done.

Photos that already have a `noglare/` version are skipped, so you can add more to `images/` and rerun.
