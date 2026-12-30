# Airship Labs Homebrew Tap

Install Airship Labs apps and command-line tools with [Homebrew](https://brew.sh/).

## Casks

| App | Requirements | Install |
| --- | --- | --- |
| [Plaintask](https://plaintask.app/) | Apple Silicon, macOS Monterey or later | `brew install --cask airshiplabs/tap/plaintask` |

## Formulas

| Formula | Commands | Install |
| --- | --- | --- |
| [plaintask-cli](https://plaintask.app/) | `plaintask` and `plaintask-mcp` | `brew install airshiplabs/tap/plaintask-cli` |

## Adding a package

Add `Casks/<name>.rb` or `Formula/<name>.rb` and list it above.
[CI](.github/workflows/ci.yml) automatically audits and installs each package.
It runs `brew test` for every formula and verifies the signature and notarization
of every app in each cask. Each cask must declare at least one `.app` bundle.
