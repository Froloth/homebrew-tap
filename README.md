# Froloth Homebrew Tap

Official Homebrew tap for **GestureHub** (macOS app) and **gesturectl** (CLI & MCP v2 server from [GestureKit](https://github.com/Froloth/GestureKit)).

## Quick Start

```bash
brew tap froloth/tap
brew trust froloth/tap   # Required on Homebrew 5+ for third-party taps
```

### Install `GestureHub.app` (Desktop App + `gesturectl` + `gesturectl-remote`)

```bash
brew install --cask froloth/tap/gesturehub
```

> Installing the `gesturehub` cask installs `GestureHub.app` into `/Applications` **and** symlinks `gesturectl` and `gesturectl-remote` into your Homebrew `bin` path.

### Install Headless `gesturectl` CLI Only (Built from `GestureKit` Source)

```bash
brew install froloth/tap/gesturectl
```

> Note: `gesturectl` and the `gesturehub` cask both provide the `gesturectl` binary — install one or the other depending on whether you want the full desktop app or headless CLI only.

### Install `hyperbuild` (Distributed LLVM CAS & Asset Catalog Xcode Build Engine)

```bash
brew install froloth/tap/hyperbuild
```

## Repositories

- **[Froloth/HyperSwiftBuild](https://github.com/Froloth/HyperSwiftBuild)** - Distributed LLVM CAS & Asset Catalog caching engine for Xcode (`Apache-2.0`)
- **[Froloth/GestureHub](https://github.com/Froloth/GestureHub)** - macOS 26 native multi-simulator hub (`GPL-3.0`)
- **[Froloth/GestureStageKit](https://github.com/Froloth/GestureStageKit)** — Embeddable 2D/3D Simulator stage views & Metal 3D `ViewInspector` (`GPL-3.0`)
- **[Froloth/GestureKit](https://github.com/Froloth/GestureKit)** — 9-module Simulator/device automation SDK, `gesturectl` CLI & MCP v2 server (`GPL-3.0`)
- **[Froloth/SensorReplay](https://github.com/Froloth/SensorReplay)** — 5-channel deterministic sensor replay SDK for iOS/watchOS/macOS (`GPL-3.0`)
