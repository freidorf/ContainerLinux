# Quirks & Known Issues

This document covers unusual behavior, compatibility issues and workarounds encountered troughout development.

## Wayland

### Nested Wayland sessions

The container runs its own KDE Plasma Wayland session nested inside the host's Wayland session.

The container must have access to the host's Wayland socket to create its nested compositor window.

### Keyboard shortcuts

Host KDE shortcuts can interfere with the nested desktop.

Some keyboard combinations are intercepted by the host compositor instead of reaching the nested Plasma session.

This is particularly noticeable when running the nested desktop fullscreen.

Thankfully KWin has a fix for this when running nested inside KWin. By focusing the nested KWin window and pressing RIGHT CTRL, it will grab both mouse and keyboard. To undo it you simply press the key again.

## Audio

### PipeWire socket access

The container does not automatically have access to the host's audio server.

The host PipeWire socket must be exposed inside the container.

The current configuration shares:

- `/run/user/1000/pipewire-0`
- `/run/user/1000/pulse`

The container's audio environment must also be configured to use the exposed sockets.

### Runtime directory

The host and container have separate runtime environments.

Incorrect `XDG_RUNTIME_DIR` configuration can cause applications to look for sockets in the wrong location.

Using the host's `XDG_RUNTIME_DIR` inside the container can temporarily fuck up your host's session, hence why we bind it to `/run/host-runtime`

## Desktop Services

### Unnecessary services

Some KDE services are designed around hardware and desktop functionality that may not be available or necessary inside the container.

Disabling unnecessary services can reduce background activity and avoid conflicts with host services.

For example, certain Bluetooth-related services may be unnecessary when Bluetooth is managed entirely by the host.

For example, the container console was constantly spamming about bluez constantly being activated by KDE.

Be careful not to disable services required by Plasma itself.

## Flatpak

### Sandbox installation issues

During testing I have encountered the following error:
`bwrap: Can't mount proc on /newroot/proc: Operation not permitted`

Flatpak initially failed to launch applications because Bubblewrap couldn't mount its own /proc filesystem and encountered a read-only /proc/sys.

Workaround:
`mount -t proc proc /mnt
mount -o remount,rw /proc/sys`

A SystemD service has been created to mitigate this automatically.

Note: Making /proc/sys writable has security implications. This workaround is intended for a "trusted" container.

## Host Integration

### Clipboard sharing

Clipboard integration between the host and nested Wayland sessions may require additional configuration.

Native clipboard communication is not necessarily automatic simply because both environments use Wayland.

A manual `wl-copy` / `wl-paste` synchronization workaround has been used successfully in this setup but has not been included in the repo because its out of my scope.

## General Notes

- Container and host configurations should be treated independently.
- Host runtime socket paths may differ between installations.
- Hardcoded UID values should be replaced with dynamically detected values where possible.
- Some workarounds may be specific to the current Arch Linux implementation.

This document is a work in progress. Additional quirks and confirmed solutions will be documented as development continues.
