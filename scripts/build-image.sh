#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Build the Alloy OS development container image.

Usage:
  ./scripts/build-image.sh [--dry-run] [--engine podman|docker] [--tag IMAGE:TAG]

Options:
  --dry-run          Print the build command without building.
  --engine ENGINE    Use podman or docker (default: auto-detect).
  --tag IMAGE:TAG    Set the image name (default: localhost/alloy-os:dev).
  -h, --help         Show this help.
EOF
}

DRY_RUN=false
ENGINE=""
TAG="localhost/alloy-os:dev"

while (($#)); do
  case "$1" in
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --engine)
      if (($# < 2)); then
        echo "error: --engine requires podman or docker" >&2
        exit 2
      fi
      ENGINE="$2"
      shift 2
      ;;
    --tag)
      if (($# < 2)); then
        echo "error: --tag requires an image name" >&2
        exit 2
      fi
      TAG="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -z "$ENGINE" ]]; then
  if command -v podman >/dev/null 2>&1; then
    ENGINE=podman
  elif command -v docker >/dev/null 2>&1; then
    ENGINE=docker
  else
    echo "error: install Podman or Docker first" >&2
    exit 1
  fi
fi

if [[ "$ENGINE" != podman && "$ENGINE" != docker ]]; then
  echo "error: engine must be podman or docker" >&2
  exit 2
fi

if [[ "$DRY_RUN" == true ]]; then
  printf 'Would run: %q build --file %q --tag %q %q\n' "$ENGINE" "$ROOT_DIR/Containerfile" "$TAG" "$ROOT_DIR"
  exit 0
fi

"$ENGINE" build --file "$ROOT_DIR/Containerfile" --tag "$TAG" "$ROOT_DIR"
printf 'Built image: %s\n' "$TAG"
