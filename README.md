# HAOGRE Homebrew Tap

Personal Homebrew tap for [HAOGRE](https://github.com/HAOGRE)'s apps.

## Usage

```bash
brew tap haogre/tap
brew install --cask claude-token-monitor-bar
```

## Casks

| Cask | Description |
|------|-------------|
| `claude-token-monitor-bar` | [ClaudeTokenMonitorBar](https://github.com/HAOGRE/ClaudeTokenMonitorBar-macOS) — Menu bar monitor for Claude Code token usage and costs |

> **Note**: The app is currently unsigned. On first launch, macOS Gatekeeper will show a warning — see the [installation guide](https://github.com/HAOGRE/ClaudeTokenMonitorBar-macOS#installation) for how to proceed, or install with `--no-quarantine`:
>
> ```bash
> brew install --cask --no-quarantine claude-token-monitor-bar
> ```
