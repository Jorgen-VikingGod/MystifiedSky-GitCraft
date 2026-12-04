#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release
case "$(dpkg --print-architecture)" in
  amd64) archive=https://archive.ubuntu.com/ubuntu ;;
  arm64) archive=https://ports.ubuntu.com/ubuntu-ports ;;
  *) echo 'Unsupported Ubuntu runner architecture' >&2; exit 1 ;;
esac

# Use the official Ubuntu archive directly instead of the runner's Azure mirror list.
sources=$(mktemp)
trap 'rm -f "$sources"' EXIT
for suite in "$VERSION_CODENAME" "$VERSION_CODENAME-updates" "$VERSION_CODENAME-security"; do
  printf 'deb [signed-by=/usr/share/keyrings/ubuntu-archive-keyring.gpg] %s %s main universe\n' "$archive" "$suite"
done > "$sources"

apt_options=(
  -o "Dir::Etc::sourcelist=$sources"
  -o Dir::Etc::sourceparts=-
  -o Acquire::https::Timeout=30
  -o Acquire::Retries=2
  -o Acquire::Languages=none
)
sudo apt-get "${apt_options[@]}" update --error-on=any
sudo DEBIAN_FRONTEND=noninteractive apt-get "${apt_options[@]}" install -y "$@"
