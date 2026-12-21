# Homebrew Tap for Maraca

Official Homebrew tap for [`maraca`](https://github.com/apenugon/maraca) — the Cargo-like package manager, zero-Bazel build/prove/test driver, and MCP server for the Rattle language ([maraca.dev](https://maraca.dev)).

## Install

```bash
brew install apenugon/tap/maraca
```

## Verify

```bash
maraca --version
maraca verify-log
```

Supported platforms:
- macOS Apple Silicon (`aarch64-darwin`)
- Linux x86-64 static musl (`x86_64-linux`)
