#!/usr/bin/env bash

set -euo pipefail

MODE="${1:-verify}"

case "${MODE}" in
  verify)
    gh actions-lock --verify
    ;;
  fix)
    gh actions-lock --no-interactive
    ;;
  *)
    echo "Unknown mode: ${MODE}"
    exit 1
    ;;
esac
