# syntax=docker/dockerfile:1.29@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
#
# Obsidian for Unraid on LinuxServer.io's baseimage-selkies: the Obsidian
# desktop app streamed to the browser as H.264 video.
#
# Obsidian comes unmodified from its official GitHub release and brings its own
# Electron, so the image carries no system browser and no build tools. The
# appdata layout matches linuxserver/obsidian, so an existing /config folder
# works as it is.
#
# Added on top of Obsidian:
#   * Self-hosted LiveSync, set up from the template on the first start
#   * Local REST API with its MCP endpoint, API key from the template
#   * A health check on that API that restarts Obsidian when it stops answering
#
# Repository:  https://github.com/junkerderprovinz/obsidian
# License:     AGPL-3.0-only (this wrapper); Obsidian has its own license
#
# renovate: datasource=docker depName=ghcr.io/linuxserver/baseimage-selkies
ARG BASE_TAG=ubunturesolute@sha256:d4ae325a438128738bfb058ef4f8e9b08ff11233e450944c40c6de23d317b7c7
FROM ghcr.io/linuxserver/baseimage-selkies:${BASE_TAG}

# Obsidian and both plugins move only with an image update: the in-app updater
# is switched off and init-obsidian replaces a plugin only with a newer one.
# renovate: datasource=github-releases depName=obsidianmd/obsidian-releases
ARG OBSIDIAN_VERSION=1.15.1
# renovate: datasource=github-releases depName=vrtmrz/obsidian-livesync
ARG LIVESYNC_VERSION=1.0.53
# renovate: datasource=github-releases depName=coddingtonbear/obsidian-local-rest-api
ARG REST_API_VERSION=5.6.0
ARG TARGETARCH

LABEL maintainer="junkerderprovinz"
LABEL org.opencontainers.image.title="obsidian"
LABEL org.opencontainers.image.description="Obsidian for Unraid with a Selkies web desktop, Self-hosted LiveSync and the Local REST API with MCP"
LABEL org.opencontainers.image.source="https://github.com/junkerderprovinz/obsidian"
LABEL org.opencontainers.image.licenses="AGPL-3.0-only"
LABEL org.opencontainers.image.vendor="junkerderprovinz"

# TITLE feeds the PWA manifest; SELKIES_UI_TITLE is the visible tab/sidebar
# title of the Selkies web client. Selkies will not start with basic auth on and
# no password, so SELKIES_ENABLE_BASIC_AUTH=false keeps the no-login default;
# the base's nginx still enforces HTTP basic auth once a real
# CUSTOM_USER/PASSWORD is set.
#
# Obsidian runs on the base's Wayland session (labwc), as it does in
# linuxserver/obsidian, and draws its own title bar, so NO_DECOR drops the one
# labwc would add. NO_GAMEPAD keeps the joystick interposer out of Electron,
# and the sidebar's app launcher has nothing to launch next to Obsidian.
#
# RESTART_APP=true turns on the base image's svc-watchdog, which runs the labwc
# autostart again when Obsidian disappears; otherwise closing it leaves an
# empty desktop until the container restarts. svc-obsidian-health relies on
# the same watchdog. It matches the autostart command line, which is why
# rootfs/defaults/autostart does not `exec` the launch.
ENV TITLE="Obsidian" \
    SELKIES_UI_TITLE="Obsidian" \
    SELKIES_ENABLE_BASIC_AUTH="false" \
    SELKIES_UI_SIDEBAR_SHOW_APPS="false" \
    PIXELFLUX_WAYLAND="true" \
    NO_DECOR="true" \
    NO_GAMEPAD="true" \
    RESTART_APP="true"

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# The release tarball holds the Electron app as it ships. On top come the
# libraries Electron loads that the base lacks, fonts for every script a note
# may be written in, and jq for the settings init-obsidian edits.
#
# The base carries a compiler toolchain that nothing here runs. Its kernel
# and C library headers would otherwise make up a good part of what a CVE scan
# reports for this image.
#
# GitHub's release downloads sometimes answer 618, which curl retries only
# with --retry-all-errors.
#
# The upgrade takes the fixes Ubuntu and Docker have published since
# LinuxServer built the base. Its edits to package config files such as
# sudoers are kept, and xvfb is held because the base replaces its Xvfb with
# a patched build that an upgraded package would overwrite.
RUN set -eux; \
    case "${TARGETARCH:-amd64}" in \
        amd64) suffix="" ;; \
        arm64) suffix="-arm64" ;; \
        *) echo "unsupported architecture ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    apt-get update; \
    apt-mark hold xvfb; \
    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y \
        -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        libgtk-3-0t64 libnss3 libnotify4 libsecret-1-0 libxss1 libxtst6 \
        libasound2t64 libgbm1 jq \
        fontconfig fonts-noto-core fonts-noto-cjk fonts-noto-color-emoji fonts-dejavu-core; \
    mkdir -p /opt/obsidian; \
    curl -fsSL --retry 3 --retry-all-errors --retry-delay 10 -o /tmp/obsidian.tar.gz \
        "https://github.com/obsidianmd/obsidian-releases/releases/download/v${OBSIDIAN_VERSION}/obsidian-${OBSIDIAN_VERSION}${suffix}.tar.gz"; \
    tar -xzf /tmp/obsidian.tar.gz -C /opt/obsidian --strip-components=1; \
    test -x /opt/obsidian/obsidian; \
    fc-cache -f >/dev/null 2>&1 || true; \
    apt-get purge -y --autoremove g++ gcc make binutils libc6-dev linux-libc-dev libxkbcommon-dev; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/*

# The plugins' release files, which init-obsidian copies into a vault. The
# manifest has to name the pinned version, so a moved tag fails the build.
RUN set -eux; \
    fetch() { \
        dir="/usr/share/obsidian/plugins/$1"; \
        mkdir -p "$dir"; \
        for f in main.js manifest.json styles.css; do \
            curl -fsSL --retry 3 --retry-all-errors --retry-delay 10 -o "$dir/$f" "https://github.com/$2/releases/download/$3/$f"; \
        done; \
        [ "$(jq -r .version "$dir/manifest.json")" = "$3" ]; \
    }; \
    fetch obsidian-livesync vrtmrz/obsidian-livesync "${LIVESYNC_VERSION}"; \
    fetch obsidian-local-rest-api coddingtonbear/obsidian-local-rest-api "${REST_API_VERSION}"

# The base serves the web client without a cache header, so browsers keep the
# page for days and show a black "connecting" screen while the container is
# stopped. no-cache makes every load ask the container first.
RUN set -eux; \
    conf=/defaults/default.conf; \
    grep -q 'location SUBFOLDER {' "$conf"; \
    sed -i 's|^\( *\)location SUBFOLDER {|&\n\1  add_header Cache-Control "no-cache" always;|' "$conf"

COPY rootfs/ /

# An appdata folder from linuxserver/obsidian keeps its labwc menu, which
# starts /usr/bin/obsidian.
RUN ln -s /usr/local/bin/obsidian /usr/bin/obsidian

# CR is stripped so a Windows checkout cannot break the banner. The base's own
# adduser branding is blanked so the log shows only the print-banner.sh block.
COPY .github/assets/banner-raw.txt /usr/local/share/banner-raw.txt
RUN tr -d '\r' < /usr/local/share/banner-raw.txt > /usr/local/share/banner.txt; \
    rm -f /usr/local/share/banner-raw.txt; \
    : > /etc/s6-overlay/s6-rc.d/init-adduser/branding 2>/dev/null || true

COPY .github/assets/icon.png /usr/share/selkies/www/icon.png

RUN chmod +x /usr/local/bin/print-banner.sh \
             /usr/local/bin/obsidian \
             /usr/local/bin/obsidian-health \
             /etc/s6-overlay/s6-rc.d/init-obsidian/run \
             /etc/s6-overlay/s6-rc.d/svc-obsidian-health/run \
             /etc/s6-overlay/s6-rc.d/svc-obsidian-ready/run \
             /defaults/autostart

# Unraid shows this as healthy or unhealthy. svc-obsidian-health runs the same
# check and restarts Obsidian itself, so a hung app does not need a container
# restart.
HEALTHCHECK --interval=30s --timeout=20s --start-period=180s --retries=2 \
    CMD ["/usr/local/bin/obsidian-health"]

EXPOSE 3001
VOLUME /config
