# Shimco Homebrew Tap

Official Homebrew tap for Shimco open-source tools. Formulas auto-update via GitHub Actions (`.github/workflows/update-formulas.yml`) using the tap's built-in `GITHUB_TOKEN` (no cross-repo PATs required).

## Available Formulae

- **`meshbeacon`** — Local LAN media gateway and smart TV autodiscovery beacon
- **`soundbed`** — Procedural ambient, lo-fi, and evolving binaural sound bed generator (CLI + MCP)
- **`cuefx`** — Procedural, cut-accurate transitions, micro-SFX, and audio transform (CLI + MCP)

## Installation

```bash
brew tap shimco/tap
brew install soundbed cuefx
brew install meshbeacon
```

## Running `meshbeacon` as a Background Daemon (macOS)

```bash
brew services start meshbeacon
```
