# Homebrew tap for auto-org

Homebrew formulae for [auto-org](https://github.com/danielgerlag/auto-org): the `aorg` command-line tool and the `aorg-server` runtime host. Prebuilt binaries are provided for macOS (Apple silicon and Intel) and Linux (x86-64 and ARM64).

## Install

```bash
brew install autonomous-organization/tap/aorg
brew install autonomous-organization/tap/aorg-server
```

Or tap once and install by name:

```bash
brew tap autonomous-organization/tap
brew install aorg aorg-server
```

## Verify

```bash
aorg --version
aorg-server --version
```

## Upgrade

```bash
brew update
brew upgrade aorg aorg-server
```

## Uninstall

```bash
brew uninstall aorg aorg-server
```

## Documentation

- [auto-org documentation](https://danielgerlag.github.io/auto-org/)
- [Installing auto-org](https://danielgerlag.github.io/auto-org/installing)
