# Homebrew tap

Homebrew formulae for our open-source developer tools. Each formula is pinned to an upstream tagged release with a verified SHA-256 download checksum. This is an independent tap, not the official Homebrew core collection.

[![Homebrew installations](https://github.com/gamail767yo-a11y/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/gamail767yo-a11y/homebrew-tap/actions/workflows/ci.yml)

## Install

If you already use Homebrew, install an individual formula by its fully qualified name. Homebrew will add this tap and may prompt for formula-specific trust. Review the formula and upstream code; do not disable Homebrew's trust policy.

| Package | Version | Platforms | Upstream |
|---|---|---|---|
| `compose-env-trace` | 0.3.0 | macOS / Linux (source) | [Compose Env Trace](https://github.com/gamail767yo-a11y/compose-env-trace) |
| `repeat-receipt` | 0.2.0 | macOS / Linux (source) | [Repeat Receipt](https://github.com/gamail767yo-a11y/repeat-receipt) |
| `git-disk-detective` | 0.2.0 | macOS / Linux (source) | [Git Disk Detective](https://github.com/gamail767yo-a11y/git-disk-detective) |
| `rulediff` | 0.2.0 | macOS / Linux (source) | [RuleDiff](https://github.com/gamail767yo-a11y/rulediff) |
| `skill-pair-ledger` | 0.2.1 | macOS / Linux (Python) | [Skill Pair Ledger](https://github.com/gamail767yo-a11y/skill-pair-ledger) |
| `agent-preflight` | 0.2.0 | Linux only (source) | [Agent Preflight](https://github.com/gamail767yo-a11y/agent-preflight) |
| `render-receipt` | 0.2.0 | Apple Silicon, macOS 13+ (published binary) | [RenderReceipt](https://github.com/gamail767yo-a11y/renderreceipt) |

```sh
brew install gamail767yo-a11y/tap/compose-env-trace
brew install gamail767yo-a11y/tap/git-disk-detective
brew install gamail767yo-a11y/tap/rulediff
brew install gamail767yo-a11y/tap/repeat-receipt
brew install gamail767yo-a11y/tap/skill-pair-ledger
# Apple Silicon only:
brew install gamail767yo-a11y/tap/render-receipt
# Linux only:
brew install gamail767yo-a11y/tap/agent-preflight
```

The Rust formulae compile from source using locked Cargo dependencies; first installation may take a few minutes. The Go formula uses its source release without external module dependencies. No package publishes logs or needs a Docker daemon or model token for its smoke test.

Platform descriptions express intended package compatibility, not a claim of testing every OS version. The [installation workflow](https://github.com/gamail767yo-a11y/homebrew-tap/actions) records exact Homebrew CI results. Upstream versions may advance independently of this tap.

## Smoke test after installation

```sh
brew test gamail767yo-a11y/tap/compose-env-trace
skill-pair-ledger demo
repeat-receipt --demo
```

Report packaging problems in [this tap](https://github.com/gamail767yo-a11y/homebrew-tap/issues). For application bugs, use each upstream repository and provide a minimal synthetic reproduction, not secrets or raw agent logs.

All upstream packages are licensed under MIT.
