#!/bin/bash

# Wayland
#########
export XDG_RUNTIME_DIR=/run/user/1000
export WAYLAND_DISPLAY=/run/host-runtime/wayland-1
# /run/host-runtime is a read-only bind of /run/user/1000 from the host OS (the layer under the container)
# We need it only so we can share the host's compositor wayland socket so we can nest KWin on top of the host's KWin
#########

# Host audio
############
export PULSE_SERVER=unix:/run/host-runtime/pulse/native
export PIPEWIRE_REMOTE=/run/host-runtime/pipewire-0
# Again we use host's xdg-runtime-dir to grab pipewire socket, without the container's xdg-runtime-dir colliding with the host's
############

# Launch nested Plasma using host's forwarded socket
exec dbus-run-session startplasma-wayland

# Note
# replace value of XDG_RUNTIME_DIR=xxxx with the one on the host
# Run on host: echo $XDG_RUNTIME_DIR
# Same for WAYLAND_DISPLAY
# while running wayland compositor on host: echo $WAYLAND_DISPLAY
