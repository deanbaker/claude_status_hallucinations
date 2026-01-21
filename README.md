# Claude Status

A fast, compiled Rust binary for rendering Claude Code's status line.

## Features

- Displays model name, token usage, context window, cost, duration, directory, and git branch
- Color-coded context usage (green < 50%, yellow 50-80%, red >= 80%)
- Shows `?` for missing fields instead of silent defaults
- Uses `git2` for native git branch detection
- Home directory shown as `🏠`

## Output Format

```
🤖 Model │ ⚡ INk⬇· OUTk⬆· │ 📊 CURRENT/MAX (%) │ 💰 $COST │ ⏱️ DURATION │ 📁 DIR │ 🌿 BRANCH
```

## Installation

### Quick Install

```bash
./install.sh
```

### Manual Install

```bash
# Build release binary
cargo build --release

# Copy to ~/.local/bin
mkdir -p ~/.local/bin
cp target/release/claude_status ~/.local/bin/claude_status

# Update ~/.claude/settings.json
```

Add to your `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.local/bin/claude_status",
    "padding": 0
  }
}
```

## Building from Source

Requires Rust 2024 edition.

```bash
cargo build --release
cargo test
```

## Dependencies

- `serde` / `serde_json` - JSON parsing
- `git2` - Native git integration

## Cost

This project cost **$7.0658** in AI credits to develop (Claude Opus 4.5).

## License

[Unlicense](https://unlicense.org/) - Public Domain
