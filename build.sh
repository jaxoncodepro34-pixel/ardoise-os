#!/bin/sh
# Ardoise OS - construction locale de l'ISO (sur Debian/Ubuntu/MX Linux).
# Attention : ~15 Go d'espace disque et du temps. Sur un PC modeste,
# préfère GitHub Actions (voir README.md).
set -e

if [ "$(id -u)" -ne 0 ]; then
    echo "Ce script doit être lancé en root :  sudo ./build.sh"
    exit 1
fi

cd "$(dirname "$0")"

# Les permissions peuvent être perdues lors d'un envoi via le site GitHub
chmod +x auto/config auto/build auto/clean
find config/hooks -type f -exec chmod +x {} +
find config/includes.chroot/usr/local/bin -type f -exec chmod +x {} +

if ! command -v lb >/dev/null 2>&1; then
    echo "Installation de live-build..."
    apt-get update
    apt-get install -y live-build
fi

lb clean --purge || true
lb config
lb build

ISO="$(ls -1 ./*.iso 2>/dev/null | head -n 1)"
if [ -n "$ISO" ]; then
    mv "$ISO" ardoise-os-1.0-amd64.iso
    sha256sum ardoise-os-1.0-amd64.iso > ardoise-os-1.0-amd64.iso.sha256
    echo
    echo "ISO prête : ardoise-os-1.0-amd64.iso"
else
    echo "Aucune ISO trouvée : consulte build.log"
    exit 1
fi
