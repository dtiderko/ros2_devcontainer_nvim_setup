#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
sudo apt-get update && rosdep update && rosdep install --from-paths "$SCRIPT_DIR/../src" --ignore-src -r -y
