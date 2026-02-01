FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:100
ENV XDG_RUNTIME_DIR=/tmp/runtime
ENV LIBGL_ALWAYS_SOFTWARE=1

RUN apt-get update && apt-get install -y \
    xpra \
    xvfb \
    libgtk-3-0 \
    libglib2.0-0 \
    libx11-6 \
    libxrender1 \
    libxext6 \
    libxrandr2 \
    libfreetype6 \
    libfontconfig1 \
    libnss3 \
    libatk-bridge2.0-0 \
    libxkbcommon0 \
    dbus-x11 \
    ca-certificates \
    adwaita-icon-theme \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p $XDG_RUNTIME_DIR && chmod 700 $XDG_RUNTIME_DIR

# Copy and extract the AppImage (no FUSE)
COPY WiiUDownloader-Linux-x86_64.AppImage /opt/WiiUDownloader.AppImage
RUN chmod +x /opt/WiiUDownloader.AppImage \
    && /opt/WiiUDownloader.AppImage --appimage-extract \
    && mv squashfs-root /opt/wiiu \
    && rm /opt/WiiUDownloader.AppImage

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 14500

CMD ["/start.sh"]
