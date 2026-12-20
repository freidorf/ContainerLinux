# ContainerLinux

Research into running Linux containers as full desktop environments using Wayland.

The goal is to explore how a container can provide an independent Linux userspace and desktop environment while sharing the host's Linux kernel and hardware.

## Concept

Instead of running a traditional virtual machine, ContainerLinux uses `systemd-nspawn` to run a separate Linux environment directly on the host kernel.

The container runs its own systemd instance, userspace, applications and KDE Plasma desktop session, while selectively sharing host resources.

## Current Implementation

The current setup uses an Arch Linux container running on an Arch Linux host.

### Features

- Independent Arch Linux userspace.
- systemd running inside the container.
- Separate user account and home directory.
- Nested KDE Plasma Wayland session.
- Shared GPU access through DRM devices.
- Host audio integration through PipeWire.
- Host input device access.
- Shared host kernel without traditional hardware virtualization.

<img width="1366" height="768" alt="2" src="https://github.com/user-attachments/assets/41964099-b81d-4761-b6c8-abd3d83b1838" />


## Container Configuration

The container is managed using `systemd-nspawn`.
See the configuration files and scripts in this repository for implementation details.

## Goals

- Explore containers as alternatives to traditional desktop virtual machines.
- Achieve near-native desktop performance.
- Maintain separation between host and container userspaces.
- Investigate the limitations of running complete desktop environments inside containers.
- Develop a reproducible installation and configuration process.

## Limitations

This project is experimental.

- Containers share the host kernel.
- Some desktop services require additional configuration.
- Container is run in an rootful mode, which may introduce security concerns.
- The current implementation is tailored to my Arch Linux environment.

## Status

Work in progress.

Configurations, documentation and implementation details may change as the project develops.

Contributions, suggestions and reproducibility reports are welcome.

---

## License

This project is licensed under the **MIT License**.
