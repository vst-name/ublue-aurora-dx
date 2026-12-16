#!/bin/bash

set -ouex pipefail

# Packages
core_packages=(
	"dnf5-plugins"
	"fedora-workstation-repositories"
	"intel-media-driver"
	"guestfs-tools"
	"virt-top"
	"iftop"
	"sysstat"
	"smem"
	"wireguard-tools"
	"fuse"
	"squashfuse"
	"encfs"
	"distribution-gpg-keys"
	"pam"
	"kio-extras"
	"node-exporter"
	"NetworkManager-openvpn"
	"ksshaskpass"
	# "powershell"
)

extra_packages=(
	"waydroid"
	"p7zip"
	"tar"
	"gzip"
	"bzip2"
	"xz"
	"lzop"
	"lzip"
	"unrar"
	"zstd"
	"xar"
	"isomd5sum"
	"iperf"
	"gpg"
	"gpg2"
	"git"
	"git-lfs"
	"zsh"
	"tmux"
	"htop"
	"btop"
	"atop"
	"gnome-terminal"
	"wget"
	"curl"
	"fzf"
	"just"
	"qt6-qtwebsockets"
	"strace"
	"nmap"
	"wireshark"
	"clamav"
	"clamd"
	"clamav-update"
	"kdepim-addons"
	"bpftool"
	"kio-gdrive"
	"graphviz"
	"libappindicator-gtk3"
	"libappindicator"
	"jetbrains-mono-fonts"
)

app_packages=(
	"btrfs-assistant"
	"kvantum"
	"kclock"
	"elisa-player"
	"smb4k"
)

game_packages=(
	"mangohud"
	"gamescope"
	"lutris"
	"protontricks"
	"steam"
)

dev_packages=(
	"cmake"
	"make"
	"sqlite-devel"
	"postgresql"
	"neovim"
	"python3-neovim"
	"python3"
	"python3-pip"
	"pipx"
)

gcc_packages=(
	"gcc"
	"gcc-c++"
	"clang"
	"clang-tools-extra"
	"extra-cmake-modules"
	"autoconf"
	"automake"
	"ninja-build"
	"gdb"
	"valgrind"
	"perf"
	"glibc-devel"
	"libstdc++-devel"
	"libcxx-devel"
	"pkg-config"
	"glibc-doc"
	"cppcheck"
)

packages=(
	"${core_packages[@]}"
	"${extra_packages[@]}"
	"${app_packages[@]}"
	"${game_packages[@]}"
	"${dev_packages[@]}"
	"${gcc_packages[@]}"
)

# negativo17 (fedora-multimedia) supplies steam and the multimedia stack; if it is unreachable,
# dnf may skip it and silently substitute packages from other repos. Fail instead.
if [[ -z "$(dnf5 -q repoquery --repo fedora-multimedia steam)" ]]; then
	echo "fedora-multimedia (negativo17) repo unavailable or has no steam" >&2
	exit 1
fi

# install rpms
dnf5 install -y "${packages[@]}" \
	/tmp/direct_packages/*.rpm || exit 1
