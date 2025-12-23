#!/bin/bash

# Configuration for uv cache pruning
# This file contains customizable settings for the uv cache pruning script

# Path to uv executable (auto-detect if not set)
UV_PATH="${UV_PATH:-$(which uv)}"

# Prune interval in seconds (default: 1 week = 604800)
PRUNE_INTERVAL="${PRUNE_INTERVAL:-604800}"

# Path to last run timestamp file
LAST_RUN_FILE="${LAST_RUN_FILE:-$HOME/.uv_prune_last_run}"

# Optional log file (leave empty for no logging)
LOG_FILE="${LOG_FILE:-}"

# Verbose output (true/false)
VERBOSE="${VERBOSE:-false}"