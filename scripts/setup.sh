#!/bin/bash

# Setup script for uv cache pruning

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "UV Cache Pruning Setup"
echo "======================"

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "uv is not installed."
    read -p "Would you like to install uv? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Installing uv..."
        curl -LsSf https://astral.sh/uv/install.sh | sh
        export PATH="$HOME/.local/bin:$PATH"
        if ! command -v uv &> /dev/null; then
            echo "Error: uv installation failed. Please install uv manually."
            exit 1
        fi
        echo "uv installed successfully."
    else
        echo "Please install uv manually and run this script again."
        exit 1
    fi
else
    echo "uv is already installed."
fi

# Make scripts executable
chmod +x "$SCRIPT_DIR/uv_prune.sh"

# Setup cron job
echo "Setting up weekly cron job..."
CRON_JOB="0 2 * * 0 $SCRIPT_DIR/uv_prune.sh"  # Every Sunday at 2 AM

# Check if cron job already exists
if crontab -l 2>/dev/null | grep -q "$SCRIPT_DIR/uv_prune.sh"; then
    echo "Cron job already exists. Skipping..."
else
    (crontab -l 2>/dev/null ; echo "$CRON_JOB") | crontab -
    echo "Cron job added: $CRON_JOB"
fi

echo "Setup completed successfully!"
echo "The uv cache will be pruned weekly via cron."
echo "You can also run manually: $SCRIPT_DIR/uv_prune.sh"