#!/bin/bash

# UV Cache Pruning Script
# Automatically prunes uv cache with catch-up functionality

# Load configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/../config"
source "$CONFIG_DIR/config.sh"

# Function to log messages
log() {
    if [ -n "$LOG_FILE" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" >> "$LOG_FILE"
    fi
    if [ "$VERBOSE" = "true" ]; then
        echo "$*"
    fi
}

# Check if uv is available
if [ ! -x "$UV_PATH" ]; then
    log "Error: uv not found at $UV_PATH"
    exit 1
fi

# Check if pruning is needed
CURRENT_TIME=$(date +%s)
if [ -f "$LAST_RUN_FILE" ]; then
    LAST_RUN=$(cat "$LAST_RUN_FILE")
    TIME_DIFF=$((CURRENT_TIME - LAST_RUN))
    if [ $TIME_DIFF -lt $PRUNE_INTERVAL ]; then
        log "Pruning not needed. Last run: $(date -d @$LAST_RUN), Next run in $((PRUNE_INTERVAL - TIME_DIFF)) seconds"
        exit 0
    fi
else
    log "First run - no last run file found"
fi

# Run pruning
log "Starting uv cache pruning..."
if "$UV_PATH" cache prune --ci; then
    log "Pruning completed successfully"
    echo $CURRENT_TIME > "$LAST_RUN_FILE"
else
    log "Error: Pruning failed"
    exit 1
fi