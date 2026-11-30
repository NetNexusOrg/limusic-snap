# Limusic Snap

Unofficial Snap package for [Limusic](https://github.com/SimoHypers/limusic), a
desktop YouTube Music client built with Tauri, Rust and SvelteKit.

[![Latest release](https://img.shields.io/github/v/release/NetNexusOrg/limusic-snap?style=flat-square&label=release)](https://github.com/NetNexusOrg/limusic-snap/releases/latest)
[![License](https://img.shields.io/github/license/NetNexusOrg/limusic-snap?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Ubuntu%2024.04%2B%20amd64-informational?style=flat-square)](#install)

<p align="center">
  <img src="docs/screenshots/screen-playlist.webp" alt="Playlist view" width="49%">
  <img src="docs/screenshots/screen-lyrics.webp" alt="Word-by-word synced lyrics" width="49%">
</p>
<p align="center">
  <img src="docs/screenshots/screen-album.webp" alt="Album page with colors adapted to the cover" width="49%">
  <img src="docs/screenshots/screen-video.webp" alt="Music video with lyrics alongside" width="49%">
</p>

> Limusic is developed by SimoHypers and licensed GPL-3.0. This Snap is not
> affiliated with or endorsed by the upstream author.

## Install

From the Snap Store:

```bash
sudo snap install limusic-community
```

Or install a GitHub release directly:

```bash
curl -LO https://github.com/NetNexusOrg/limusic-snap/releases/download/v1.4.1-7/limusic-community_1.4.1-7_amd64.snap
curl -LO https://github.com/NetNexusOrg/limusic-snap/releases/download/v1.4.1-7/limusic-community_1.4.1-7_amd64.snap.sha256
sha256sum -c limusic-community_1.4.1-7_amd64.snap.sha256
sudo snap install --dangerous ./limusic-community_1.4.1-7_amd64.snap
```

Ubuntu 24.04 or newer on `amd64`. The app appears in the desktop menu, or run
`limusic-community` in a terminal.

## Release channels

| Channel | Upstream source | Version | Store | Status |
| --- | --- | --- | --- | --- |
| `stable` | latest stable release | `1.4.1-7` | `latest/stable` | automatic, every 6 h |
| `candidate` | latest release candidate | `<version>-<revision>` | `latest/candidate` | automatic, every 3 h |
| `beta` | `dev` branch | `git-dev-<sha>` | `latest/beta` | dormant |
| `edge` | `master` branch | `git-<sha>` | `latest/edge` | dormant |

Only `stable` and `candidate` are built automatically. The `beta` and `edge`
workflows exist but are not scheduled; they run only when triggered by hand.
A new upstream release or release candidate is picked up by the scheduled run
and published both to the Snap Store and as a GitHub Release.

The Snap Store name `limusic` belongs to another publisher, so this project is
published as `limusic-community`. Store installs track `latest/stable`; the
GitHub Releases carry the same binaries for every channel.

## What works

- YouTube Music streaming and Google login.
- Local music from your home directory.
- Audio playback through libmpv, with MPRIS media keys and a tray icon.
- Synced lyrics, artwork-based colors and music videos, including H.264/AAC.
- Last.fm scrobbling, with the API credentials built in.
- A single running instance, so links open in the window you already have.
- Updates through snapd, not the in-app updater.

## Known limitations

- **Discord Rich Presence** — snapd has no interface for the host Discord socket.
- **Start on login** — a strict Snap cannot write the host autostart file.
- **Karaoke** — CPU always works, GPU acceleration is best-effort.
- **wallust/pywal** — reads host dotfiles the `home` interface does not expose.

Full details, diagnostics and workarounds:
[docs/packaging.md](docs/packaging.md).

## Build

```bash
sudo snap install snapcraft --classic
sudo snap install lxd && lxd init --minimal
snapcraft pack --use-lxd
```

The result is `limusic-community_1.4.1-7_amd64.snap`. Build options, Last.fm credentials,
CI, interfaces and publishing are documented in
[docs/packaging.md](docs/packaging.md).

New upstream releases are detected daily and published automatically; see
[Automation](docs/packaging.md#automation).

## Links and credits

- Upstream: [SimoHypers/limusic](https://github.com/SimoHypers/limusic)
- Releases: [NetNexusOrg/limusic-snap](https://github.com/NetNexusOrg/limusic-snap/releases)
- Packaging issues: [NetNexusOrg/limusic-snap/issues](https://github.com/NetNexusOrg/limusic-snap/issues)
- Upstream bugs: [SimoHypers/limusic/issues](https://github.com/SimoHypers/limusic/issues)
- License: GPL-3.0, see [LICENSE](LICENSE). Limusic is by SimoHypers; this
  packaging is maintained by NetNexusOrg.
- Screenshots are from the upstream project.
