#!/bin/bash
# Updates the system and Flatpak (asks for the sudo password only once)
sudo -v || exit 1
sudo apt update && sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=a apt full-upgrade -y -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" && sudo apt autoremove --purge -y && sudo flatpak update -y
OUT=$(sudo needrestart -b)
KSTA=$(echo "$OUT" | sed -n 's/^NEEDRESTART-KSTA: //p')
UCSTA=$(echo "$OUT" | sed -n 's/^NEEDRESTART-UCSTA: //p')
SVC=$(echo "$OUT" | sed -n 's/^NEEDRESTART-SVC: //p')
if [ "$KSTA" = "2" ] || [ "$KSTA" = "3" ]; then
 echo "REBOOT REQUIRED: a new kernel is installed."
elif [ "$UCSTA" = "2" ] || [ "$UCSTA" = "3" ]; then
 echo "REBOOT RECOMMENDED: new CPU microcode is installed."
else
 echo "The kernel is up to date, no reboot needed."
fi
if [ -n "$SVC" ]; then
 echo "Services using outdated libraries (can be restarted by hand, not urgent):"
 echo "$SVC" | sed 's/^/  - /'
 echo "To restart one: sudo systemctl restart NAME"
fi
