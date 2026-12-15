# Open Wander Homebrew Tap

Homebrew packages for [Open Wander](https://github.com/open-wander) tools.

## Installation

```bash
brew install --cask open-wander/tap/ramble
brew install --cask open-wander/tap/wander
```

Homebrew 6.0 and later load casks from third-party taps only when they are trusted. Installing a cask by its full name, as above, trusts that cask. To trust every cask in this tap instead, run `brew trust open-wander/tap`. See [Tap Trust](https://docs.brew.sh/Tap-Trust).

If `brew upgrade` reports `Refusing to load cask open-wander/tap/<name> from untrusted tap`, the cask was installed before it was trusted. Run `brew trust --cask open-wander/tap/<name>` once, then upgrade.

## Available Packages

| Cask | Description |
|------|-------------|
| `ramble` | CLI for deploying Nomad packs and jobs |
| `wander` | Workload orchestrator: agent, CLI and web UI. The client runs on macOS and Linux; the server runs on Linux only |

## Updating

```bash
brew update
brew upgrade --cask ramble
brew upgrade --cask wander
```
