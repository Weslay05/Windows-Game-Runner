#!/usr/bin/env bash
# USAGE: script game-path-to-executable profile/file

# --- Important Variables ---

BASH_DIR=${BASH_SOURCE[0]%/*}
PROFILES_DIR="$BASH_DIR/mod-profiles"
INFO_LEVEL="debug" # [ "release", "debug" ]

available_profiles=( "test/default.me3" "" )
special_profiles=( "" "" )


# --- Runtime Variables ---

FOUND_GENERIC="false"
FOUND_SPECIAL="false"
FOUND_ANY="false"


# --- Search for profile in list ---

# Search for normal profiles
for profile in "${available_profiles[@]}"; do
	if [ "$profile" = "$1" ]; then
		[ "$INFO_LEVEL" = "debug" ] && echo "✅ Found generic profile: ( $profile )";
		FOUND_GENERIC="$profile";
	fi;
done

# Check for special profiles
for profile in "${special_profiles[@]}"; do
	if [ "$profile" = "$1" ]; then
		[ "$INFO_LEVEL" = "debug" ] && echo "✅ Found special mod-profile: ( $profile )";
		FOUND_SPECIAL="$profile";
	fi;
done

# check if anything was found
[ "$FOUND_GENERIC" != "false" ] && FOUND_ANY="true"
[ "$FOUND_SPECIAL" != "false" ] && FOUND_ANY="true"


# --- Error messages ---

[ "$FOUND_ANY" = "false" ] && [ ! -f "$PROFILES_DIR/$1" ] && echo "❌ Profile ( $1 ) / not-in-list + no-such-file / Please check your spelling or create a new profile, then add it to the list." && exit 1
[ "$FOUND_ANY" = "false" ] && [ -f "$PROFILES_DIR/$1" ] && echo "❌ Profile ( $1 ) / not-in-list + file-exists / please add the profile to the list." && exit 2
[ "$FOUND_ANY" = "true" ] && [ ! -f "$PROFILES_DIR/$1" ] && echo "❌ Profile ( $1 ) / in-list + no-such+file / deprecated list, please remove ( $1 ) from there." && exit 3


# --- Execute Scripts ---
[ "$FOUND_GENERIC" != "false" ] && echo "✅ Starting profile ( $FOUND_GENERIC )..." && exec "$PROFILES_DIR/game.exe__launcher.sh" "$FOUND_GENERIC"
