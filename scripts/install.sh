#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: ./scripts/install.sh /path/to/your/repo" >&2
  exit 1
fi

TARGET_REPO="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_ROOT="$KIT_ROOT/files"

if [ ! -d "$SOURCE_ROOT" ]; then
  echo "Could not find kit files directory: $SOURCE_ROOT" >&2
  exit 1
fi

if [ ! -d "$TARGET_REPO" ]; then
  echo "Target repository does not exist: $TARGET_REPO" >&2
  exit 1
fi

echo "Installing Bounty Anti-Slop Kit"
echo "Source: $SOURCE_ROOT"
echo "Target: $TARGET_REPO"
echo

cd "$SOURCE_ROOT"

find . -type f | while read -r file; do
  relative="${file#./}"
  destination="$TARGET_REPO/$relative"
  destination_dir="$(dirname "$destination")"

  mkdir -p "$destination_dir"

  if [ -e "$destination" ]; then
    cp "$file" "$destination.example"
    echo "exists  -> wrote example: $relative.example"
  else
    cp "$file" "$destination"
    echo "copied  -> $relative"
  fi
done

echo
echo "Done."
echo "Review copied files before committing them."
