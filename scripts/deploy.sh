#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/..";

[ -z "$(git status --porcelain)" ] || { echo "Uncommitted changes" >&2; exit 1; }

pnpm build
id="$(date +%Y%m%d%H%M%S)_$(git rev-parse --short HEAD)"
tar -czf - -C dist . | ssh portfolio-deploy "deploy $id"
