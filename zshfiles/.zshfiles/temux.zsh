tdev() {
  # Default to the current directory (.) if no path is passed
  local target_dir="${1:-.}"
  
  # Resolve the full absolute path
  export PROJECT_DIR="$(cd "$target_dir" 2>/dev/null && pwd)"
  
  if [ -z "$PROJECT_DIR" ]; then
    echo "Error: Directory '$target_dir' does not exist."
    return 1
  fi

  # Set the session name to the folder's name (dots replaced with underscores for tmux compatibility)
  export SESSION_NAME="$(basename "$PROJECT_DIR" | tr '.' '_')"

  # Load the template with the injected variables
  tmuxp load -y project-template
}
