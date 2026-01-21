#!/bin/bash
set -euo pipefail

# Claude Status - Installation Script

INSTALL_DIR="${HOME}/.local/bin"
BINARY_NAME="claude_status"
SETTINGS_FILE="${HOME}/.claude/settings.json"

echo "Building release binary..."
cargo build --release

echo "Installing to ${INSTALL_DIR}..."
mkdir -p "${INSTALL_DIR}"
cp "target/release/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"
chmod +x "${INSTALL_DIR}/${BINARY_NAME}"

echo "Binary installed to: ${INSTALL_DIR}/${BINARY_NAME}"

# Check if settings.json exists and offer to update
if [[ -f "${SETTINGS_FILE}" ]]; then
    echo ""
    echo "To use this status line, add the following to ${SETTINGS_FILE}:"
    echo ""
    echo '  "statusLine": {'
    echo '    "type": "command",'
    echo '    "command": "~/.local/bin/claude_status",'
    echo '    "padding": 0'
    echo '  }'
    echo ""
else
    echo ""
    echo "Note: ${SETTINGS_FILE} not found."
    echo "Create it with the statusLine configuration above."
fi

echo "Installation complete!"
