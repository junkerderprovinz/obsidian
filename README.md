<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/obsidian-banner-dark.png">
    <img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/obsidian-banner.png" alt="Obsidian: your second brain, behind your own walls" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/junkerderprovinz/obsidian/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/obsidian/build.yml?branch=main&label=Build&style=for-the-badge&logo=githubactions&logoColor=white" alt="Build" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/obsidian/actions/workflows/lint.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/obsidian/lint.yml?branch=main&label=Lint&style=for-the-badge&logo=githubactions&logoColor=white" alt="Lint" height="36"></a>&nbsp;
  <a href="https://hub.docker.com/r/junkerderprovinz/obsidian"><img src="https://img.shields.io/docker/pulls/junkerderprovinz/obsidian?style=for-the-badge&logo=docker&logoColor=white&label=Pulls&color=1d99f3" alt="Docker Pulls" height="36"></a>&nbsp;
  <a href="https://hub.docker.com/r/junkerderprovinz/obsidian"><img src="https://img.shields.io/docker/image-size/junkerderprovinz/obsidian/latest?style=for-the-badge&logo=docker&logoColor=white&label=Size&color=1d99f3" alt="Image Size" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/obsidian/pkgs/container/obsidian"><img src="https://img.shields.io/badge/Arch-amd64%20%7C%20arm64-success?style=for-the-badge&logo=linux&logoColor=white" alt="Arch" height="36"></a>&nbsp;
  <a href="https://obsidian.md/"><img src="https://img.shields.io/badge/App-Obsidian-7c3aed?style=for-the-badge&logo=obsidian&logoColor=white" alt="Obsidian" height="36"></a>&nbsp;
  <a href="https://ca.unraid.net/apps?q=obsidian"><img src="https://img.shields.io/badge/Unraid-Template-f15a2c?style=for-the-badge&logo=unraid&logoColor=white" alt="Unraid" height="36"></a>&nbsp;
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-AGPL--3.0-blue?style=for-the-badge&logo=gnu&logoColor=white" alt="License: AGPL-3.0" height="36"></a>
</p>

<p align="center">
<b>Obsidian, in your browser.</b> Your vault on your own server, open from any device. No VNC client, no local install.<br>
The full Obsidian desktop app runs inside one container and streams to your browser over <a href="https://github.com/selkies-project/selkies">Selkies</a> (H.264 video). ParleyPort and the Local REST API with MCP come with it switched on, and Self-hosted LiveSync is ready to switch on from the template.
</p>

<br>

<p><a id="table-of-contents" href="#table-of-contents"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/table-of-contents-dark.svg"><img src=".github/assets/sections/table-of-contents.svg" alt="Table of Contents" width="100%"></picture></a></p>

1. [Download](#1-download)
2. [Support](#2-support)
3. [What it does](#3-what-it-does)
4. [Getting started](#4-getting-started)
5. [LiveSync and the REST API](#5-livesync-and-the-rest-api)
6. [Moving over from linuxserver/obsidian](#6-moving-over-from-linuxserverobsidian)
7. [How AI is used here](#7-how-ai-is-used-here)

<br>

<p><a id="1-download" href="#1-download"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/1-download-dark.svg"><img src=".github/assets/sections/1-download.svg" alt="1. Download" width="100%"></picture></a></p>

<!-- download-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/group-server-dark.svg"><img src=".github/assets/sections/group-server.svg" alt="Server" width="100%"></picture>
</p>
<p align="center">
  <a href="https://ca.unraid.net/apps?q=obsidian"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(-23.082,-20.153,888.064,285.606))" alt="Install from Unraid&#x27;s Community Applications" width="168.773" height="54.278"></a>
  <a href="https://mos-official.net/apps.html?search=Obsidian"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(890.918,-20.153,888.064,285.606))" alt="Install from the MOS Hub" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/zimaos-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(1804.918,-20.153,888.064,285.606))" alt="Install from the ZimaOS and CasaOS store" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/umbrel-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(2718.918,-20.153,888.064,285.606))" alt="Install from the umbrelOS community app store" width="168.773" height="54.278"></a>
  <br>
  <a href="https://github.com/junkerderprovinz/truenas-apps#obsidian"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(3632.918,-20.153,888.064,285.606))" alt="Install on TrueNAS with a ready-made YAML file" width="168.773" height="54.278"></a>
  <a href="#proxmox-ve"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(4546.918,-20.153,888.064,285.606))" alt="Run it on Proxmox VE" width="168.773" height="54.278"></a>
  <a href="#synology"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(5460.918,-20.153,888.064,285.606))" alt="Run it on a Synology NAS" width="168.773" height="54.278"></a>
  <a href="#qnap"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(6374.918,-20.153,888.064,285.606))" alt="Run it on a QNAP NAS" width="168.773" height="54.278"></a>
  <br>
  <a href="#ugreen"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(7288.918,-20.153,888.064,285.606))" alt="Run it on a UGREEN NAS" width="168.773" height="54.278"></a>
  <a href="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/compose.yaml"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(8202.918,-20.153,888.064,285.606))" alt="Download the docker-compose file" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/obsidian/releases/latest"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(9116.918,-20.153,888.064,285.606))" alt="Download the source archive" width="168.773" height="54.278"></a>
</p>
<!-- /download-buttons -->

<br>

<p><a id="2-support" href="#2-support"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/2-support-dark.svg"><img src=".github/assets/sections/2-support.svg" alt="2. Support" width="100%"></picture></a></p>

<p align="center">
A one-knight job: I build it, keep it running, work through the issues and add what people ask for, until nothing is missing. It is free, with no accounts, no telemetry, no ads and no paid tier. No asterisk anywhere. Nothing readable ever leaves your own walls. Forged on evenings and weekends, with heart and stubbornness.
</p>

<p align="center">
If it has earned a place on your server or computer, toss a coin to your knight: it helps cover the costs and keeps the project alive. It also makes this knight's heart beat a little faster. Three ways below, whichever suits you.
</p>

<!-- give-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <a href="https://buymeacoffee.com/junkerderprovinz"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(10030.918,-20.153,888.064,285.606))" alt="Buy me a coffee" width="168.773" height="54.278"></a>
  <a href="https://www.paypal.com/donate/?hosted_button_id=76FVV52TKXTUS"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(10944.918,-20.153,888.064,285.606))" alt="PayPal" width="168.773" height="54.278"></a>
  <a href="https://junkerderprovinz.github.io/junkerderprovinz/"><img src="https://raw.githubusercontent.com/junkerderprovinz/obsidian/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(11858.918,-20.153,888.064,285.606))" alt="Donate with crypto" width="168.773" height="54.278"></a>
</p>
<!-- /give-buttons -->

<br>

<p><a id="3-what-it-does" href="#3-what-it-does"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/3-what-it-does-dark.svg"><img src=".github/assets/sections/3-what-it-does.svg" alt="3. What it does" width="100%"></picture></a></p>

- **The real app.** This is the Obsidian desktop app itself, unmodified from Obsidian's own GitHub release, for amd64 and arm64. Community plugins, themes and the graph view work as they do on a desktop.
- **Self-hosted LiveSync on board.** Fill in your CouchDB in the template and the first start sets LiveSync up in your vault, end-to-end encrypted if you give it a passphrase. Leave the fields empty and LiveSync stays off.
- **ParleyPort on board.** A new vault has [ParleyPort](https://github.com/junkerderprovinz/parleyport) switched on. Join a group with the twelve words from another device and the vault syncs with your other devices, end-to-end encrypted, with no account and no server to run. Until then it connects nowhere.
- **The Local REST API with MCP on board.** It answers on ports 27123 (HTTP) and 27124 (HTTPS), so scripts and AI tools that speak MCP can read and write your notes at `http://<server>:27123/mcp/`. The API key can come from the template.
- **Back on its own.** A health check asks the REST API every 30 seconds. If it stops answering twice in a row, the container restarts Obsidian, not itself, and Unraid shows the container as unhealthy until it is back. Close Obsidian by accident and it starts again within a few seconds as well.
- **Versions you choose.** Obsidian and its plugins update with the image, never behind your back. The in-app updater is off, and a plugin is only ever replaced by a newer version.
- **Just Obsidian.** It opens maximized in the browser tab, with no panels, menus or launchers around it.
- **Nothing lost on updates.** Settings live in `/config`, your vault in `/config/vault` or wherever you map it.

<br>

<p><a id="4-getting-started" href="#4-getting-started"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/4-getting-started-dark.svg"><img src=".github/assets/sections/4-getting-started.svg" alt="4. Getting started" width="100%"></picture></a></p>

On Unraid, install **Obsidian** from [Community Applications](https://ca.unraid.net/apps?q=obsidian). Anywhere else, one container is enough:

```sh
docker run -d --name obsidian -p 3001:3001 -p 27123:27123 -p 27124:27124 \
  --shm-size=1gb --memory=2g --cpus=2 \
  -e PUID=99 -e PGID=100 \
  -v /path/to/config:/config \
  junkerderprovinz/obsidian:latest
```

Then open `https://<server>:3001` and accept the self-signed certificate once. On the first start Obsidian opens a new vault at `/config/vault`. To keep it on a share instead, map that share to `/config/vault` before the first start.

Obsidian asks once whether you trust the vault's plugins. Click **Trust author and enable plugins**, otherwise the REST API, ParleyPort and LiveSync stay off.

> [!NOTE]
> The WebUI has no login by default, for use on a trusted LAN. Set `CUSTOM_USER` and `PASSWORD` to turn on the built-in login, and never expose the WebUI or the REST API ports to the internet without a VPN or an authenticating reverse proxy in front.

The template starts the container with 2 GB of memory and two CPU cores, which is plenty for a vault of a few thousand notes. Raise `--memory` in Extra Parameters for a very large vault or many plugins.

### Other Docker hosts

[compose.yaml](compose.yaml) runs Obsidian on any Linux server with Docker. Put it in a folder of its own, point the folders under `volumes` at your files and start it with `docker compose up -d`. The folders are created next to the file.

- **Synology:** see [Synology](#synology) below.
- **QNAP:** see [QNAP](#qnap) below.
- **UGREEN:** see [UGREEN](#ugreen) below.
- **Proxmox:** see [Proxmox VE](#proxmox-ve) below.
- **MOS:** install Obsidian from the [MOS Hub](https://mos-official.net/apps.html?search=Obsidian).
- **ZimaOS and CasaOS:** add the [community store](https://github.com/junkerderprovinz/zimaos-apps#install) and install Obsidian from it.
- **umbrelOS:** add the [community app store](https://github.com/junkerderprovinz/umbrel-apps#install) and install Obsidian from it.

### Proxmox VE

Proxmox VE 9.1 and newer turn the container image into a container of its own. Without the Docker layer, Obsidian needs less memory and disk, and Proxmox backs it up together with its container. Its data stays in a folder under `/srv/obsidian` on the host. Proxmox still calls this a technology preview.

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/junkerderprovinz/proxmox-apps/main/image.sh) install obsidian
```

To update, run the same line with `update` in place of `install`. It replaces the container and keeps the folder and the address.

Docker works just as well, nothing is wrong with it. Create a container with Docker using the Community Scripts and start the compose file in it, as under [Other Docker hosts](#other-docker-hosts):

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/community-scripts/ProxmoxVE/main/ct/docker.sh)"
```

For a virtual machine instead, take `vm/docker-vm.sh` from the same place.

### Synology

In Container Manager (DSM 7.2 or newer), open **Project** and click **Create**. Pick a folder for Obsidian and upload [compose.yaml](compose.yaml). Container Manager does not create missing folders, so create the ones the file names under `volumes` in File Station first.

### QNAP

In Container Station, open **Applications** and click **Create**. Paste [compose.yaml](compose.yaml) and point the folders under `volumes` at a share, for example `/share/Container/obsidian`.

### UGREEN

In the Docker app of UGOS Pro, open **Project** and click **Create**. Pick a folder for Obsidian and paste [compose.yaml](compose.yaml).

On its first start the container takes over the folders under `volumes`. Set `PUID` and `PGID` to your own user's IDs so the files stay yours and you can still open them over the network. `id` over SSH shows them, and the first user on a Synology is usually 1026 in group 100.

<sub>The Synology logo is a trademark of Synology Inc. and the QNAP logo a trademark of QNAP Systems, Inc., both registered in Taiwan and other regions.</sub>

<br>

<p><a id="5-livesync-and-the-rest-api" href="#5-livesync-and-the-rest-api"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/5-livesync-and-the-rest-api-dark.svg"><img src=".github/assets/sections/5-livesync-and-the-rest-api.svg" alt="5. LiveSync and the REST API" width="100%"></picture></a></p>

**[Self-hosted LiveSync](https://github.com/vrtmrz/obsidian-livesync)** keeps the vault in step with your other devices through your own CouchDB. Set these in the template before the first start:

| Variable | What goes in |
|---|---|
| `LIVESYNC_COUCHDB_URL` | The address of your CouchDB, such as `https://couchdb.example.com` or `http://192.168.1.20:5984` |
| `LIVESYNC_COUCHDB_DATABASE` | The database the vault syncs to, `obsidian` by default |
| `LIVESYNC_COUCHDB_USER` and `LIVESYNC_COUCHDB_PASSWORD` | A CouchDB user with access to that database |
| `LIVESYNC_PASSPHRASE` | The end-to-end encryption passphrase. Use the same one as on your other devices, or leave it empty for no encryption |

The container writes these into the vault's LiveSync settings once, when the vault has none yet, and turns LiveSync on with live sync and sync on start. A vault that already syncs keeps its own settings, whatever the template says. Everything after that, such as the device name or the sync mode, is set in LiveSync's own settings tab.

**[Local REST API with MCP](https://github.com/coddingtonbear/obsidian-local-rest-api)** is on in a new vault, listening on both ports. It makes up its own API key on the first start, which you find in its settings tab. To set the key yourself, put it in `REST_API_KEY`; the container writes it into the vault on every start, so the template is the one place to change it. MCP clients connect to `http://<server>:27123/mcp/` with the key as a bearer token.

**[ParleyPort](https://github.com/junkerderprovinz/parleyport)** is on in a new vault and waits for a group. In its settings tab you start a group, or join one with the twelve words another device shows. The vault then syncs end-to-end encrypted through a relay, with no account and no CouchDB. A vault that already runs ParleyPort keeps its group and settings.

All three plugins come with the image at a fixed version. The container installs them, and replaces an installed copy only when the image brings a newer version, so a plugin you updated yourself is never pushed back.

<br>

<p><a id="6-moving-over-from-linuxserverobsidian" href="#6-moving-over-from-linuxserverobsidian"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/6-moving-over-from-linuxserverobsidian-dark.svg"><img src=".github/assets/sections/6-moving-over-from-linuxserverobsidian.svg" alt="6. Moving over from linuxserver/obsidian" width="100%"></picture></a></p>

The appdata folder of linuxserver/obsidian works as it is. Stop the old container, point this one at the same folder as `/config`, with the same `PUID`, `PGID` and any vault mapping you had, and start it. Obsidian opens the vault it had open before, with its plugins, settings and REST API key. LiveSync keeps its own settings and is not set up again.

Two things change: Obsidian does not update itself here, the version comes with the image, and the Chromium and xterm entries in the old desktop menu have nothing behind them any more, because this image carries neither.

<br>

<p><a id="7-how-ai-is-used-here" href="#7-how-ai-is-used-here"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/7-how-ai-is-used-here-dark.svg"><img src=".github/assets/sections/7-how-ai-is-used-here.svg" alt="7. How AI is used here" width="100%"></picture></a></p>

One knight builds this, and AI is one of the tools I work with, the same way I work with an editor or a compiler. It helps me write code and documentation and it checks my work, and that saves me a good many evenings. It does not make the decisions, though. I read and understand everything before it ships, and if something here breaks, that is on me and not on the tool.

You do not have to take my word for it. The code is open and every release note is written by hand. The issue tracker shows how problems actually get handled, including the ones I got wrong the first time. If you find something that is not right, open an issue and I will look at it.

<br>

Questions, bugs, ideas or feature requests? Please [open a GitHub issue](https://github.com/junkerderprovinz/obsidian/issues). A question about Obsidian itself is best asked in the [Obsidian forum](https://forum.obsidian.md/).

<sub>[Obsidian](https://obsidian.md/) is made by Dynalist Inc., and this project is not affiliated with or endorsed by it. The Obsidian name, logo and app icon are trademarks of their owner and are used here only to name the application this image packages. The packaging here is AGPL-3.0; see [LICENSE](LICENSE) and [NOTICE](NOTICE) for the bundled software.</sub>
