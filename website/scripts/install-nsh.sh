#!/usr/bin/env bash
# Installs the stable `nsh` CLI release for the website's build (the gallery is
# published with `nsh package --target web`). Prints the directory that holds
# `nsh`; in GitHub Actions it is also added to PATH.
#
#   NSH_VERSION  the release tag (default below: v0.11.0; website.yml sets it too)
set -euo pipefail
export NSH_VERSION="${NSH_VERSION:-v0.11.0}"
curl -fsSL "https://github.com/longbridge/nsh/releases/download/$NSH_VERSION/install.sh" | sh
bin="$HOME/.nsh/bin"
"$bin/nsh" --version >&2
[[ -n "${GITHUB_PATH:-}" ]] && echo "$bin" >> "$GITHUB_PATH"
echo "$bin"
