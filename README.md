# UV Cache Pruner: Automated Python UV Cache Management Tool

An automated tool for pruning UV cache in Python projects. Easily manage and clean UV package manager caches with weekly scheduling, catch-up functionality, and configurable settings for optimal disk space management.

## Features

- **Automated Pruning**: Automatically prunes uv cache to free up disk space
- **Weekly Scheduling**: Runs weekly via cron job (configurable)
- **Catch-up Functionality**: Automatically runs if a scheduled run was missed
- **Configurable**: Easy-to-modify configuration for intervals, paths, and logging
- **Logging Support**: Optional logging to file with verbose output
- **Easy Setup**: One-command installation and setup

## Prerequisites

- Bash shell
- curl (for uv installation)
- Linux/macOS with cron support

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/uv-cache-pruner.git
   cd uv-cache-pruner
   ```

2. **Run the setup script:**
   ```bash
   ./scripts/setup.sh
   ```

   The setup script will:
   - Check for uv installation and offer to install it if missing
   - Make scripts executable
   - Set up a weekly cron job (Sunday 2 AM by default)

## Usage

### Automatic (Recommended)
Once set up, the tool runs automatically every week via cron.

### Manual Run
You can also run the pruning manually:
```bash
./scripts/uv_prune.sh
```

### Configuration
Edit `config/config.sh` to customize:
- `UV_PATH`: Path to uv executable
- `PRUNE_INTERVAL`: Time between runs (default: 604800 seconds = 1 week)
- `LAST_RUN_FILE`: Path to timestamp file
- `LOG_FILE`: Optional log file path
- `VERBOSE`: Enable verbose output (true/false)

Example configuration:
```bash
export UV_PATH="/usr/local/bin/uv"
export PRUNE_INTERVAL=86400  # Daily
export LOG_FILE="$HOME/uv_prune.log"
export VERBOSE=true
```

## How It Works

The tool uses a timestamp file to track the last pruning run. When executed:

1. Checks if enough time has passed since the last run
2. If yes, runs `uv cache prune --ci`
3. Updates the timestamp file
4. Logs the operation (if logging enabled)

The catch-up functionality ensures that if the system was off during a scheduled run, the next execution will perform the pruning.

## Workflow

```mermaid
graph TD
    A[Cron Trigger Weekly] --> B[Execute uv_prune.sh]
    B --> C{Check Last Run}
    C -->|More than 1 week ago| D[Run uv cache prune --ci]
    C -->|Within 1 week| E[Exit - No action needed]
    D --> F[Update timestamp file]
    F --> G[Log completion]

    H[Manual Run] --> B
```

## Troubleshooting

### Common Issues

**"uv not found" error:**
- Ensure uv is installed and in your PATH
- Run `./scripts/setup.sh` to reinstall

**Cron job not running:**
- Check cron logs: `grep CRON /var/log/syslog`
- Verify cron job: `crontab -l`
- Ensure scripts are executable: `chmod +x scripts/uv_prune.sh`

**Permission denied:**
- Make sure the user running the script has write access to the cache directory
- Check uv permissions

### Logs
If logging is enabled, check the log file specified in `config/config.sh`.

### Manual Testing
Test the script manually:
```bash
VERBOSE=true ./scripts/uv_prune.sh
```

## Uninstallation

1. Remove the cron job:
   ```bash
   crontab -e
   # Remove the line containing uv_prune.sh
   ```

2. Remove the project directory:
   ```bash
   rm -rf uv-cache-pruner
   ```

3. Remove timestamp file:
   ```bash
   rm ~/.uv_prune_last_run
   ```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

If you encounter issues or have questions:
- Check the troubleshooting section
- Open an issue on GitHub
- Review uv documentation: https://docs.astral.sh/uv/