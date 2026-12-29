#!/bin/sh
#
# Put the Calamares installer shortcut on the live user's desktop.
# This follows the approach used by pardus-installer.
#

if command -v xdg-user-dirs-update >/dev/null 2>&1; then
    xdg-user-dirs-update
fi

desktop_dir=""
if command -v xdg-user-dir >/dev/null 2>&1; then
    desktop_dir="$(xdg-user-dir DESKTOP 2>/dev/null)"
fi
[ -n "$desktop_dir" ] || desktop_dir="$HOME/Desktop"

source_file="/usr/share/applications/install-pardus.desktop"
target_file="$desktop_dir/install-pardus.desktop"

if [ -r "$source_file" ]; then
    mkdir -p "$desktop_dir"
    cp -pf "$source_file" "$target_file"
    chmod 755 "$target_file"
fi
