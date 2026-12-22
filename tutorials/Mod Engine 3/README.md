# Mod Engine 3 Installation Tutorial

## Simple

### Structure

**Example Structure**: *considering ( `.` = where the exe lives )*

- `default.me3` contains the standard procedure: **linking to the mods**.
- **This here is Critical**: `$COMPABILITY_TOOLS_PATH/.custom-bins/$ME3_BIN_DIR_NAME/bin/me3.exe`

```txt
./mod-profiles
└── test
    ├── default.me3
    ├── mods
    │   ├── CustomLantern
    │   │   ├── config.ini
    │   │   ├── CustomLantern.dll
    │   │   ├── loader.ini
    │   │   └── log.txt
    │   ├── SkipTheIntro
    │   │   ├── config.ini
    │   │   ├── load.txt
    │   │   ├── log.txt
    │   │   └── SkipTheIntro.dll
    │   └── UnlockTheFps
    │       ├── UnlockTheFps.dll
    │       ├── UnlockTheFps.ini
    │       ├── UnlockTheFps.log
    │       └── UnlockTheFps.zh-CN.ini
    └── start.bat
```

*Considering the file you start is named like this: `game-executable__whatever__profile` | example: `eldenring.exe__modded-me3__test` (Separating with `__` ).

Remember: Profiles in my example live under the `mod-profiles` dir ( See Above )*

### Simple script addition

**To use Mod Engine 3 add this to at the end of your script.**

*Alternatively replace `ME3_PROFILE="${ME3_PROFILE%*.sh}"` with `ME3_PROFILE="$1"` to get a generic mod launcher.*

```bash
# ... things above


echo "--- Using ME3 ---"
# Format game.exe__something__optional__last-is-profile.sh

# Primary
ME3_PROFILE_START_FILE_NAME="start.bat"
ME3_BIN_DIR_NAME="2026-08-12_v0.13.0_me3-windows-amd64_989b522214e39c83d701f4182c4f0a86ad79a30a"

# Set Definitions
ME3_PROFILE="$(basename "${BASH_SOURCE[0]##*__}")"
ME3_PROFILE="${ME3_PROFILE%*.sh}"
ME3_PROFILE_DIR="$ScDIR/mod-profiles/$ME3_PROFILE/"
ME3_PROFILE_EXEC="$ME3_PROFILE_DIR/$ME3_PROFILE_START_FILE_NAME"

# Moving Binary data
ME3_DIR="$COMPABILITY_TOOLS_PATH/.custom-bins/$CUSTOM_BIN_USED"
WIN_CUSTOM_BIN_DIR="$WINEPREFIX/drive_c/users/steamuser/custom-bins/me3/bin"
mkdir -p "$WIN_CUSTOM_BIN_DIR/" && rsync -a --delete "$ME3_DIR/bin/" "$WIN_CUSTOM_BIN_DIR"

umu-run "$ME3_PROFILE_EXEC"
```

---

Here's an **example of my start.bat file:**

```bat
@echo off
:: Switch to UTF-8
chcp 65001

:: trap '' SIGINT SIGQUIT SIGTSTP

set "BIN=%USERPROFILE%\custom-bins\me3\bin"

echo BIN=%BIN%

if not exist "%BIN%\" (
    echo ERROR: BIN directory not found!
    pause
    exit /b 1
)

echo BIN directory found!

set "PATH=%BIN%;%PATH%"

dir
me3 launch -p ./default.me3 -e ../../eldenring.exe
```

## Little more advanced Routing version

Instead of the additions from above: **see example-scripts**

Main FLow: **mod-profile-router.sh** -> **any-launcher.sh** -> **start.bat**

### Structure Advanced

```bash
game-root-folder
├── game.exe
├── mod-profile-router.sh
└── mod-profiles
    ├── chill
    │   ├── any-mod
    │   │   ├── mod.dll
    │   │   └── other-files.ini
    │   ├── default.me3
    │   ├── other-mod
    │   │   ├── mod.dll
    │   │   └── other-files.ini
    │   ├── start.bat
    │   └── testing.me3
    ├── game.exe__generic-launcher.sh
    ├── game.exe__special1-launcher.sh
    ├── game.exe__special2-launcher.sh
    └── test
        ├── any-mod
        │   ├── mod.dll
        │   └── other-files.ini
        ├── default.me3
        ├── fast-version.me3
        ├── start.bat
        └── testing.me3
```

For the launcher, everything before __ is just used as name for the **WINEPREFIX**

- At least **for** the **generic launcher**, the **file in the profiles-dir has to be named `start.bat`**.
- `start.bat` contains the **relative path** to the **game.exe**.

---

All 3 can be used in this way:

**Usage**: `script.sh path/to/profile/file.me3` (Automatic 2nd and 3rd get it trough router).

### When to change the "advanced" examples?

- **other game executable**: change `start.bat`.
- **other mod loader**: change `start.bat` and `game.exe__launcher.sh` (*custom bin folders*)
- **New generic profile added**: add it to the list of `mod-profile-router.sh`.
