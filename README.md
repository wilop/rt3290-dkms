# rt3290-dkms

Bluetooth driver and initialization service for Ralink RT3290.

## URL:
-   [Git Repository](https://github.com/wilop/rtbth-dkms "https://github.com/wilop/rtbth-dkms")

## This package provides:
-   DKMS-based kernel module `rtbth`.
-   Systemd service to initialize `/dev/rtbth` and launch `rtbt`.
-   System-sleep script to keep Bluetooth working and to restore original state. 

## Installation:

### Using kcp:

```bash
kcp -i rt3290-dkms
```

### Using makepkg and pacman:

Clone or download this repository, unzip if necessary.

```bash
cd rt3290-dkms
makepkg -s --check --clean
sudo pacman -U rt3290-dkms-*-pkg.tar.zst
```

## Uninstall

```bash
sudo pacman -Rns rt3290-dkms
```

## Diagnostics 

Check service status:

```bash
systemctl status ralink-bt.service
```

View logs:

```bash
journalctl -u ralink-bt.service
```

View logs for system-sleep (Power Management):

```bash
journalctl -t ralink-bt
```

## To start manually:

```bash
sudo systemctl enable ralink-bt.service
sudo systemctl start ralink-bt.service
```
## Troubleshooting

If dkms hooks fails during installation try:

To verify module source status:

```bash
dkms status
```

To add, build and install:

```bash
sudo dkms add -m rtbth-dkms/3.9.6.*
sudo dkms build -m rtbth-dkms/3.9.6.*
sudo dkms install -m rtbth-dkms/3.9.6.*
```

To uninstall, unbuild and remove:

```bash
sudo dkms uninstall -m rtbth-dkms/3.9.6.*
sudo dkms unbuild -m rtbth-dkms/3.9.6.*
sudo dkms remove -m rtbth-dkms/3.9.6.*
```
