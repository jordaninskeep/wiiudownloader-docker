#!/usr/bin/env bash
set -e

# Force GTK to use X11
export GDK_BACKEND=x11

# Runtime paths
export XDG_RUNTIME_DIR=/tmp/runtime
export LIBGL_ALWAYS_SOFTWARE=1

# Set home dir to data
export HOME=/data

# Start XPRA and the extracted AppImage
xpra start :100 \
  --bind-tcp=0.0.0.0:14500 \
  --html=on \
  --daemon=no \
  --exit-with-children \
  --start-child=/opt/wiiu/AppRun \
  --pulseaudio=no \
  --notifications=yes \
  --clipboard=yes \
  --speaker=no \
  --microphone=no
