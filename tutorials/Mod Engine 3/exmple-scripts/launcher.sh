# I won't provide everything here but just get the rest of the normal Windows-Game-Executor script and paste it in here, up to the Starting game Thing.

echo "";
echo "Starting: ($GAME_PATH)"
echo "";

echo "--- Using ME3 ---"
# Moving Binary data
CUSTOM_BIN_USED="2026-08-12_v0.13.0_me3-windows-amd64_989b522214e39c83d701f4182c4f0a86ad79a30a" # IMPORTANT
ME3_DIR="$COMPABILITY_TOOLS_PATH/.custom-bins/$CUSTOM_BIN_USED"
WIN_CUSTOM_BIN="$WINEPREFIX/drive_c/users/steamuser/custom-bins/me3/bin"
mkdir -p "$WIN_CUSTOM_BIN/" && rsync -a --delete "$ME3_DIR/bin/" "$WIN_CUSTOM_BIN"

TARGET_DIR="$ScDIR/${1%/*}"
TARGET_FILE="${1##*/}"
echo "Checking for directory ( $TARGET_DIR ) file ( $TARGET_FILE )"
[ ! -f "$TARGET_DIR/$TARGET_FILE" ] && echo "❌ Either the file or folder doesn't exist/match." && exit 1

echo "Starting Profile ( $TARGET_DIR/$TARGET_FILE )"
umu-run "$TARGET_DIR/start.bat" "$TARGET_FILE"
