#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release
case "$(dpkg --print-architecture)" in
  amd64) archive=https://archive.ubuntu.com/ubuntu ;;
  arm64) archive=https://ports.ubuntu.com/ubuntu-ports ;;
  *) echo 'Unsupported Ubuntu runner architecture' >&2; exit 1 ;;
esac

# Use the official Ubuntu archive directly instead of the runner's Azure mirror list.
apt_dir=$(mktemp -d)
sources="$apt_dir/sources.list"
update_config="$apt_dir/update.conf"
trap 'rm -f -- "$sources" "$update_config"; rmdir -- "$apt_dir"' EXIT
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
# Ubuntu's command-not-found hook can fail on missing command indexes even
# after the package indexes have downloaded. CI only needs package indexes.
# APT reads -c after the runner's configuration, so #clear removes its hooks
# for this update without changing the runner's files.
printf '%s\n' '#clear APT::Update::Post-Invoke-Success;' > "$update_config"
sudo apt-get "${apt_options[@]}" -c "$update_config" \
  -o Acquire::IndexTargets::deb::CNF::DefaultEnabled=false update --error-on=any
sudo DEBIAN_FRONTEND=noninteractive apt-get "${apt_options[@]}" install -y "$@"
