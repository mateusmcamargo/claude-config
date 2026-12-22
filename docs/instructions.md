# Global instructions

The `instructions/` folder contains the instructions that Claude Code reads at the start of every session, in any project. The installation script copies each `.md` file of that folder to `~/.claude/`.

## Files

| File | Destination | Content |
|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Code preferences (comments in English, 4-space indentation and no newline at the end of the file) and the rule of running tests only on request |
| `keybindings.md` | `~/.claude/keybindings.md` | Keyboard and mouse shortcuts in use (Hyprland, title bar, Waybar, VSCodium, Neovim and other programs) |

`CLAUDE.md` imports `keybindings.md` with the `@keybindings.md` reference, resolved from the directory of the file itself. For this reason, the two files must stay in the same folder.

## Installation rules

1. A file identical to the repository's is not changed, which makes running it repeatedly safe.
2. An existing, different file is copied to `<name>.bak-<date and time>` before being replaced.
3. Files in `~/.claude` that do not exist in `instructions/` are not changed.

## Maintenance

When creating, changing or removing a shortcut, update `instructions/keybindings.md`. Changes made directly in `~/.claude/CLAUDE.md` or `~/.claude/keybindings.md` return to the repository with the `sync-from-local` script, which copies only the files already present in `instructions/`.