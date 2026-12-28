#!/usr/bin/env bash

set -euo pipefail

sudo apt-get update
sudo apt-get install -y cmake libglpk-dev
Rscript .devcontainer/setup.R
