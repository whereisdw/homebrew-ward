# homebrew-ward

Official Homebrew tap for **[ward](https://github.com/whereisdw/ward)** — a fast, read-only Rust CLI that audits local Claude Code and Codex session logs for secret exposure (`[masked]`), destructive commands, external network calls, and risky permissions. Zero network calls, zero telemetry.

## Install (Apple Silicon macOS)

```sh
brew install whereisdw/ward/ward
ward audit
```

Intel Macs and Linux users can install from source:

```sh
cargo install --git https://github.com/whereisdw/ward.git --locked
```

## Raycast extension

Prefer a macOS UI? After installing the `ward` CLI, install the official extension from the **[Raycast Store](https://raycast.com/dawon_lee/ward-audit)**.

## Links

- Source & docs: [github.com/whereisdw/ward](https://github.com/whereisdw/ward)
- Website & guides: [whereisdw.github.io/ward/](https://whereisdw.github.io/ward/)
