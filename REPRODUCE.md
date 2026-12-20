# Reproducing ContainerLinux

This guide describes how to recreate the ContainerLinux environment on an Arch Linux host.

The setup uses `systemd-nspawn` to run an independent Arch Linux userspace with KDE Plasma running as a nested Wayland desktop.

## 1. Requirements

### Host system

- Arch Linux.
- systemd.
- `systemd-nspawn` and `machinectl`.
- `arch-install-scripts` (for `pacstrap`).
- A working KDE Wayland desktop session.
- A GPU with DRM support.
- PipeWire (for host audio integration).

Install the required host packages:

```bash
sudo pacman -S arch-install-scripts
```

## 2. Create the container

Create the container directory:

```bash
sudo mkdir -p /var/lib/machines/archlinux
```

Install the base Arch Linux userspace:

```bash
sudo pacstrap -K -c /var/lib/machines/archlinux \
    base \
    systemd \
    dbus \
    plasma-desktop \
    plasma-workspace \
    kwin \
    pipewire \
    pipewire-pulse \
    wireplumber \
    wayland \
    xorg-xwayland
```

## 3. Configure systemd-nspawn

Create the configuration directory:

```bash
sudo mkdir -p /etc/systemd/nspawn
```

Copy the repository's `archlinux.nspawn` configuration:

```bash
sudo cp ContainerLinux/etc/systemd/nspawn/archlinux.nspawn /etc/systemd/nspawn/archlinux.nspawn
```

## 4. Initial container configuration

Start a shell inside the container:

```bash
sudo systemd-nspawn -D /var/lib/machines/archlinux
```

Set the root password:

```bash
passwd
```

Create a separate desktop user:

```bash
useradd -m -G wheel,audio,video,input,render USERNAME
passwd USERNAME
```

Configure sudo access for the `wheel` group if required:

```bash
EDITOR=nano visudo
```

Uncomment:

```text
%wheel ALL=(ALL:ALL) ALL
```

Exit the container:

```bash
exit
```

## 5. (Optional) Fix Flatpak Apps
```bash
sudo cp ContainerLinux/etc/systemd/system/flatpak-mitigation.service /var/lib/machines/archlinux/etc/systemd/system/flatpak-mitigation.service
```

Then enable it AFTER starting the container
```bash
sudo systemctl enable --now flatpak-mitigation.service
```

## 6. Start the container through machinectl

Ensure systemd-machined is running:

```bash
sudo systemctl enable --now systemd-machined
```

Start the container:

```bash
sudo machinectl start archlinux
```

Verify that it is running:

```bash
machinectl list
```

Enter the container:

```bash
sudo machinectl login archlinux
```

Then login as your user you created.

## 7. Launch KDE Plasma

Launch the nested Plasma session using the repository's launcher.
The launcher is located in the cloned repo at ContainerLinux/home/userX/startplasma.sh
Copy it into the container:
On host run
```bash
sudo cp ContainerLinux/home/userX/startplasma.sh /var/lib/machines/archlinux/home/USERNAME/startplasma.sh
```

Then back in the container:

```bash
chmod +x startplasma.sh

./startplasma.sh
```

The launcher must use the host Wayland socket and initialize an appropriate D-Bus session.

See the launcher script for the exact environment configuration.

## 8. Verification

Once the desktop is running, verify the following:

- The nested KDE desktop appears inside the host session.
- Applications launch successfully.
- Flatpak apps launch succesfuly.
- GPU acceleration is available.
- Audio works through the host.

## Notes

This guide describes the current Arch Linux implementation.

Some configuration values, particularly UID mappings, runtime directories and Wayland socket names, are specific to the original environment and may need adjustment.

The container is highly privileged and shares the host kernel. It should not be treated as a security boundary against untrusted applications or users.

This project is experimental. Successful reproduction may require additional configuration depending on the host environment.

See QUIRKS.md for more information.
