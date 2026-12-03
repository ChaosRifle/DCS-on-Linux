#!/bin/bash
ver='0.1.0'
# edit the following path to your DCS core game directory.
PREFIX="/run/media/$USER/SN850X 2TB/games/dcs-world"
LUTRIS_PREFIX="/run/media/chaos/SN850X 2TB/games/dcs-world-lutris"

# documentation/explanation

# standalone-to-lutris-symlinker.sh DELETES files from lutris install, and then symbolic links (symlinks) a standalone helper-install's files into the lutris prefix, to merge the paths into one.

# this is done so many helper scripts will work seemlessly on lutris with minimal effort, and allows retaining a vr proton launch and a wine install for other purposes.

# The "true" files are the helper-install files, its perfectly safe to delete the entire lutris prefix to remove the symlinks.

# Caveats: This ONLY symlinks the game files and savegames folders. mod installs, game updates, and fixerscripts (the shell scripts that aren't launcher/helper) will work. Changes to other locations, like the registry, will only effect the helper install.



if [ "$(id -u)" -eq 0 ]; then # ensure our scripts are never run as root
  echo "Please do not run scripts off the internet as root"
  exit 0
fi

anchor_dir="$(pwd)"

if [ ! "$#" -eq 0 ]; then PREFIX="$1"; LUTRIS_PREFIX="$2"; fi

if [ -d "$PREFIX" ] && [ -d "$LUTRIS_PREFIX" ]; then
  cd "$PREFIX/drive_c/Program Files/Eagle Dynamics/DCS World"
  rm -rf "$LUTRIS_PREFIX/drive_c/Program Files/Eagle Dynamics/DCS World"
  ln -sd "$PREFIX/drive_c/Program Files/Eagle Dynamics/DCS World" "$LUTRIS_PREFIX/drive_c/Program Files/Eagle Dynamics"

  cd "$PREFIX/drive_c/users/$USER/Saved Games"
  rm -rf "$LUTRIS_PREFIX/drive_c/users/steamuser/Saved Games/"
  mkdir -p "$LUTRIS_PREFIX/drive_c/users/steamuser"                     #safety check, should exist unless lutris changes something
  if [ -d "$LUTRIS_PREFIX/drive_c/users/$USER/Saved Games/" ]; then     # should be handled by lutris symlink, redundant check for safety
    rm -rf "$LUTRIS_PREFIX/drive_c/users/$USER/Saved Games/"
    mkdir -p "$LUTRIS_PREFIX/drive_c/users/$USER"                       #safety check, should exist unless lutris changes something
  fi
  ln -sd "$PREFIX/drive_c/users/$USER/Saved Games/" "$LUTRIS_PREFIX/drive_c/users/steamuser"
  if [ ! -d "$LUTRIS_PREFIX/drive_c/users/$USER/Saved Games/" ]; then   # should be handled by lutris symlink, redundant check for safety
    ln -sd "$PREFIX/drive_c/users/$USER/Saved Games/" "$LUTRIS_PREFIX/drive_c/users/$USER"
  fi
else
  echo "error, lutris or SA prefix was not detected!"
  cd "$anchor_dir"
  unset anchor_dir
  exit 1
fi
cd "$anchor_dir"
unset anchor_dir
