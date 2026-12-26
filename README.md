# Update and Upgrade - Debian Family

Update and upgrade script for Debian-based systems. Runs apt and Flatpak updates in one go and reports whether a reboot is needed because of the kernel, CPU microcode or services.

## What it does

1. Asks for the sudo password once.
2. Updates the package lists and runs a full upgrade, then removes unused packages.
3. Updates Flatpak applications.
4. Checks with `needrestart` what is pending and tells you:
   - **Kernel**: a new kernel is installed and a reboot is required.
   - **CPU microcode**: new microcode is installed and a reboot is recommended.
   - **Services**: services still using outdated libraries. These are listed separately and can wait until the next reboot.

## Requirements

- A Debian-based system (Debian, Ubuntu and derivatives)
- `needrestart`: `sudo apt install needrestart`
- Flatpak. If you do not use it, remove `&& sudo flatpak update -y` from the update line.

## Usage

```bash
chmod +x updateUpgrade.sh
./updateUpgrade.sh
```

## Example output

```
The kernel is up to date, no reboot needed.
Services using outdated libraries (can be restarted by hand, not urgent):
  - bluetooth.service
  - docker.service
To restart one: sudo systemctl restart NAME
```

## Notes

- Services are restarted automatically during the upgrade, except those `needrestart` prefers not to touch (for example `dbus`, `systemd-logind` or the display manager). Restarting those by hand can freeze the desktop, so leave them for the next reboot.
- The kernel check is the one that matters: until you reboot, the system keeps running the old kernel.
