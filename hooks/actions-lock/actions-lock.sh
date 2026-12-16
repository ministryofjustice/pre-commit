#!/usr/bin/env bash

set -euo pipefail

MODE="${1:-verify}"
LOCKFILE=".github/workflows/actions.lock"

case "${MODE}" in
verify)
  gh actions-lock --verify
  ;;
fix)
  gh actions-lock --no-interactive
  if [[ -e "${LOCKFILE}" ]]; then
    TRACKED_LOCKFILE="$(git ls-files -- "${LOCKFILE}")"
    if [[ -z "${TRACKED_LOCKFILE}" ]]; then
      echo "Review and stage ${LOCKFILE} before committing." >&2
      exit 1
    fi
  fi
  ;;
*)
  echo "Unknown mode: ${MODE}"
  exit 1
  ;;
esac
