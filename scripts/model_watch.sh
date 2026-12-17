#!/bin/bash

WATCH_DIR="$HOME/Downloads"
DEST_DIR="$HOME/Documents/Bambu/models"
HASH_DB="$HOME/.cache/model_hash_list.txt"
EXT_PATTERN="\.(stl|obj|3mf|step|stp)$"

mkdir -p "$DEST_DIR"
mkdir -p "$(dirname "$HASH_DB")"

log_info() {
  logger -t "model-watch" -p user.info "INFO: $1"
  echo "[INFO] $1"
}
log_warn() {
  logger -t "model-watch" -p user.notice "WARN: $1"
  echo "[WARN] $1"
}
log_error() {
  logger -t "model-watch" -p user.err "ERR: $1"
  echo "[ERR] $1" >&2
}

log_info "Monitoring started on $WATCH_DIR"

# Initialize hash database
find "$DEST_DIR" -type f -regextype posix-extended -iregex ".*$EXT_PATTERN" -exec sha256sum {} + > "$HASH_DB" 2> /dev/null || :
log_info "Initialization complete. $(wc -l < "$HASH_DB") models indexed."

# Start the inotifywait loop
inotifywait -m -e close_write --format '%f' "$WATCH_DIR" | while read -r FILENAME; do
  if [[ $(echo "$FILENAME" | tr '[:upper:]' '[:lower:]') =~ $EXT_PATTERN ]]; then

    # 1. Rename POSIX stlye
    # shellcheck disable=SC2001
    SAFE_NAME=$(echo "$FILENAME" | sed 's/[^a-zA-Z0-9._-]/_/g')
    TEMP_PATH="$DEST_DIR/$SAFE_NAME"

    # 2. Move file
    if [[ -f "$TEMP_PATH" ]]; then
      SAFE_NAME="${SAFE_NAME%.*}_$(date +%s).${SAFE_NAME##*.}"
      TEMP_PATH="$DEST_DIR/$SAFE_NAME"
    fi

    mv "$WATCH_DIR/$FILENAME" "$TEMP_PATH"

    # 3. Calculate hash
    NEW_HASH=$(sha256sum "$TEMP_PATH" | awk '{print $1}')

    # 4. Check duplicate
    if grep -q "^$NEW_HASH" "$HASH_DB"; then
      log_warn "Duplicate content detected. Removing: $FILENAME"
      rm "$TEMP_PATH"
      notify-send "3D Organizer" "Duplicate removed: $FILENAME"
    else
      # 5. Save
      echo "$NEW_HASH $TEMP_PATH" >> "$HASH_DB"
      log_info "New model saved: $SAFE_NAME (Hash: ${NEW_HASH:0:8}...)"
      notify-send "3D Organizer" "Saved: $SAFE_NAME"
    fi
  fi
done
