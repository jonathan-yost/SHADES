#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -ne 1 ]; then
	echo "Usage: $0 user@target" >&2
	exit 1
fi

TARGET="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FOLDER_NAME="$(basename "$SCRIPT_DIR")"

echo "Transferring '$FOLDER_NAME' to '$TARGET:~/$FOLDER_NAME'..."

# Copy this directory as a same-named folder in the target user's home directory.
scp -r "$SCRIPT_DIR" "$TARGET:~/"

echo "Transfer complete."