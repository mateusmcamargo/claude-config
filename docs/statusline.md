# Status line

The status line shows three lines and is run by Claude Code on every interface update. Claude Code sends a JSON through standard input; the script parses it and prints the formatted text.

## Files

| System | File | Dependencies |
|---|---|---|
| Windows | `statusline/statusline.ps1` | PowerShell and `git` |
| Linux and macOS | `statusline/statusline.sh` | `bash`, `jq` and `git` |

## Displayed content

### Linux and macOS

| Line | Items |
|---|---|
| 1 | Usage of the 5-hour limit, time until reset, repository name and current branch |
| 2 | Usage of the weekly limit, time until reset and last file handled |
| 3 | Model, context usage, last action, lines added and removed, total tokens, prompt cache hit rate and session duration |

The limit values are shared between sessions through files in `~/.cache/claude-statusline`. The Linux version uses glyphs from a Nerd Font and writes, in `$XDG_RUNTIME_DIR/claudebar`, the model, the effort and the permission mode shown in the window title bar (`winsnap` plugin, from the `arch-config` repository).

### Windows

The Windows version still uses the previous layout: context usage on line 1 and weekly usage on line 2, without the 5-hour limit.

The cache hit rate is the ratio between the tokens read from the cache and the total input tokens of the last API call (read, written and not cached). Green means 90% or more, yellow from 70% to 89% and red below 70%. The item is omitted while no call has been recorded.

The usage limit items depend on the `rate_limits` field, available only on some plans.

## Bar colors

| Usage range | Color |
|---|---|
| Below 50% | Green |
| From 50% to 79% | Yellow |
| 80% or more | Red |

## Fields read from the JSON

`model.display_name`, `workspace.current_dir`, `context_window.used_percentage`, `context_window.current_usage`, `context_window.total_input_tokens`, `context_window.total_output_tokens`, `cost.total_duration_ms`, `cost.total_lines_added`, `cost.total_lines_removed`, `transcript_path` and `rate_limits.five_hour`, `rate_limits.seven_day`, `effort.level` and `model.id`.

## Manual test

```powershell
'{"model":{"display_name":"Test"},"context_window":{"used_percentage":42}}' | powershell -NoProfile -File statusline\statusline.ps1
```

## Customization

The two versions must keep the same layout. When changing one, apply the equivalent change to the other and update this document.