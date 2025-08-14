#!/bin/bash

# =============================
# CONFIGURATION
# =============================
WATCH_DIR="$HOME/Projects"  # Change this to your projects folder
LOG_FILE="/tmp/auto_venv_daemon.log"

# Colors
CYAN="\033[96m"
YELLOW="\033[93m"
RESET="\033[0m"

# Banner
echo -e "${CYAN}
 █████╗ ██╗   ██╗████████╗ ██████╗     ██╗   ██╗███████╗███╗   ██╗██╗   ██╗
██╔══██╗██║   ██║╚══██╔══╝██╔═══██╗    ██║   ██║██╔════╝████╗  ██║██║   ██║
███████║██║   ██║   ██║   ██║   ██║    ██║   ██║█████╗  ██╔██╗ ██║██║   ██║
██╔══██║██║   ██║   ██║   ██║   ██║    ╚██╗ ██╔╝██╔══╝  ██║╚██╗██║██║   ██║
██║  ██║╚██████╔╝   ██║   ╚██████╔╝     ╚████╔╝ ███████╗██║ ╚████║╚██████╔╝
╚═╝  ╚═╝ ╚═════╝    ╚═╝    ╚═════╝       ╚═══╝  ╚══════╝╚═╝  ╚═══╝ ╚═════╝
${YELLOW}Made by Abdullah Malik${RESET}
"

# Check dependencies
for pkg in inotifywait python3-venv pip; do
    if ! command -v ${pkg%%-*} &>/dev/null; then
        echo "[!] Installing missing package: $pkg"
        sudo apt-get install -y $pkg
    fi
done

# Function: Create venv and run Python file
process_python_file() {
    FILE_PATH="$1"
    DIR_PATH="$(dirname "$FILE_PATH")"
    VENV_DIR="$DIR_PATH/.venv"

    echo "[+] Processing: $FILE_PATH" | tee -a "$LOG_FILE"

    # Create venv if not exists
    if [ ! -d "$VENV_DIR" ]; then
        echo "[+] Creating venv in $VENV_DIR" | tee -a "$LOG_FILE"
        python3 -m venv "$VENV_DIR"
        source "$VENV_DIR/bin/activate"
        pip install --upgrade pip setuptools wheel
    else
        source "$VENV_DIR/bin/activate"
    fi

    # Install requirements if exists
    if [ -f "$DIR_PATH/requirements.txt" ]; then
        echo "[+] Installing dependencies..." | tee -a "$LOG_FILE"
        pip install --break-system-packages -r "$DIR_PATH/requirements.txt"
    fi

    # Run the Python file
    python "$FILE_PATH"
    deactivate
}

# Watch directory for new Python files
echo "[+] Watching $WATCH_DIR for new Python files... Logs: $LOG_FILE"
inotifywait -m -r -e create --format "%w%f" "$WATCH_DIR" | while read FILE
do
    if [[ "$FILE" == *.py ]]; then
        process_python_file "$FILE"
    fi
done

