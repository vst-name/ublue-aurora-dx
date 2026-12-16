#!/usr/bin/bash

set -euxo pipefail

flatpaks_to_remove=(
    "org.gnome.DejaDup"
    "org.gnome.World.PikaBackup"
    "org.mozilla.firefox"
    "org.mozilla.Thunderbird"
    "org.fedoraproject.MediaWriter"
)

flatpak uninstall --assumeyes --delete-data "${flatpaks_to_remove[@]}" || true # allow-swallow

flatpak update --noninteractive
flatpak uninstall --unused --delete-data --assumeyes
