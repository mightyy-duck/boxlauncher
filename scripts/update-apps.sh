#!/bin/sh
# Moves every app submodule in apps/ to the newest commit of its main branch (then review and commit the pointer changes).
# First time on a new computer:  git clone --recurse-submodules <this repo>   (private apps need access to their repo)
set -e
cd "$(dirname "$0")/.."
git submodule update --init --remote --recursive "$@"
git submodule status
