<p align="center">
  <img src="https://kenn.io/favicon.svg" width="160" height="160" alt="Kenn logo">
</p>

<h1 align="center">Homebrew Tap</h1>

<p align="center">
  <a href="Formula"><img src="https://img.shields.io/badge/Ruby-Homebrew-CC342D?logo=ruby&amp;logoColor=white" alt="Ruby Homebrew formulae"></a>
  <a href="https://discord.gg/fDnmxB8Wkq"><img src="https://img.shields.io/badge/Discord-Join-5865F2?logo=discord&amp;logoColor=white" alt="Discord"></a>
</p>

<p align="center">
  <a href="#available-formulas">Documentation</a> ·
  <a href="#installation">Setup Guide</a> ·
  <a href="https://docs.brew.sh/Taps">About Homebrew Taps</a>
</p>

**Install Kenn's developer tools with Homebrew.**

This tap holds the Homebrew formulae and casks for Kenn's open-source tools.
The command-line tools install on macOS and Linux, on Intel and ARM. Ghosthub
is a Mac app for Apple Silicon.

## What you can do

- **Track work.** [kata](#kata) is an issue tracker for coding agents and the
  people steering them.
- **Review and look back.** [roborev](#roborev) reviews each commit with AI
  agents, and [agentsview](#agentsview) searches past agent sessions and tracks
  their cost.
- **Keep your records.** [docbank](#docbank) stores documents with version
  history, and [msgvault](#msgvault) archives email and chat.
- **Run many workspaces.** [kwt](#kwt) manages Git worktrees, and
  [Ghosthub](#ghosthub) shows local and remote tmux sessions in a native Mac app.

## Installation

You need [Homebrew](https://docs.brew.sh/Installation). Install any tool by its
full name:

```bash
brew install kenn-io/tap/docbank
```

Always use the full name. Homebrew has its own `agentsview`, `kata`, `msgvault`,
and `roborev` packages, and a short name installs those instead. The full name
also tells Homebrew to [trust](https://docs.brew.sh/Tap-Trust) that one item.

### Switching from `wesm/taps`

The old `wesm/taps` tap is deprecated for these formulae. Use `kenn-io/tap`
for new installs and updates.

To see which tap each formula came from:

```bash
brew list --formula --full-name
```

If one is listed under `wesm/taps`, uninstall it and install it from this tap.
For example:

```bash
brew uninstall roborev
brew install kenn-io/tap/roborev
```

## Available Casks

### Ghosthub

[Ghosthub](https://ghosthub.ai/) is a native macOS terminal for local and
remote tmux fleets. It requires Apple Silicon and macOS 15 or newer.

```bash
brew install kenn-io/tap/ghosthub
```

## Available Formulas

### agentsview

Browse, search, and track costs across local AI coding agent sessions.

```bash
brew install kenn-io/tap/agentsview
```

**Quick Start:**

```bash
agentsview serve
agentsview report usage daily
```

For full documentation, visit [agentsview.io](https://agentsview.io).

### docbank

Store, search, and export documents with version history.

```bash
brew install kenn-io/tap/docbank
```

For documentation, visit [docbank.ai](https://docbank.ai).

### kata

Track issues in a local ledger that coding agents and people share.

```bash
brew install kenn-io/tap/kata
```

For documentation, visit [katatracker.com](https://katatracker.com/docs/).

### kwt

Manage Git worktrees from a terminal dashboard or a scriptable CLI.

```bash
brew install kenn-io/tap/kwt
```

Homebrew also installs tmux, which kwt uses to open workspaces. kwt needs Git
2.20 or newer.

For documentation, visit [kwt.sh](https://kwt.sh/docs/).

### msgvault

Archive email and chat with offline search, analytics, and a web UI.

```bash
brew install kenn-io/tap/msgvault
```

For documentation, visit [msgvault.io](https://msgvault.io/docs/).

### roborev

Automatic code review daemon for git commits using AI agents.

```bash
brew install kenn-io/tap/roborev
```

**Quick Start:**

```bash
cd your-repo
roborev init      # Install post-commit hook
git commit -m "..." # Reviews happen automatically
roborev tui       # View reviews in interactive UI
```

For full documentation, visit [roborev.io](https://roborev.io).
