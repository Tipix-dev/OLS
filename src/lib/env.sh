# ===== Paths =====
OLS_DIR="$HOME/.local/share/OLS"
LOG_FILE="$OLS_DIR/logs/events.log"
DEBUG_LOG_FILE="$OLS_DIR/logs/debug.log"

export OLS_VERSION=$(cat "$OLS_DIR/.version" || echo "Unknown")
info() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [OLS]["$(basename "$0")"][INFO] $*" >> "$LOG_FILE"
}

warn() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [OLS]["$(basename "$0")"][WARN] $*" >> "$LOG_FILE"
}

ee() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [OLS]["$(basename "$0")"][EE] $*" >> "$LOG_FILE" && \
    echo "$(date '+%Y-%m-%d %H:%M:%S') [OLS]["$(basename "$0")"][EE] $*" >> "$DEBUG_LOG_FILE"
    exit 1
}

panic() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [OLS]["$(basename "$0")"][PANIC] $*" >> "$LOG_FILE" && \
    echo "$(date '+%Y-%m-%d %H:%M:%S') [OLS]["$(basename "$0")"][PANIC] $*" >> "$DEBUG_LOG_FILE"
    exit 1
}

# Load command completion only in interactive Bash shells.
if [[ -n "${BASH_VERSION:-}" && "$-" == *i* ]]; then
    OLS_COMPLETION_FILE="$OLS_DIR/lib/completions/ols.bash"
    if [[ -r "$OLS_COMPLETION_FILE" ]]; then
        # shellcheck source=src/lib/completions/ols.bash
        source "$OLS_COMPLETION_FILE"
    fi
fi
