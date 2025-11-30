#!/bin/bash

# function for connection check
function connected {
  # Resolve the full path to the script's directory
  REAL_PATH="$(dirname "$(readlink -f "$0")")"
  PARENT_DIR="$(dirname "$REAL_PATH")"
  UTILS_DIR="$PARENT_DIR/utils"

  # Import necessary variables and functions
  source "$UTILS_DIR/check_sudo.sh"

  # prompt for sudo
  # password if required
  allow_sudo

  $SUDO ping -c 1 github.com &>/dev/null
}

# Check for internet connectivity to GitHub
function check_connection {
  if ! connected; then
    echo "${BOLD} This won't work, you are offline !${RESET}"
    exit 0
  fi
}
