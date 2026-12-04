#!/usr/bin/env bash
# Claude Code status line for Linux and macOS. Requires jq and git.
# Line 1: 5h limit usage, time until it resets, repository (branch).
# Line 2: weekly limit usage, time until it resets, current file.
# Line 3: model, context window usage, last action, lines added/removed, tokens, prompt cache,
# session time.

input="$(cat)"
j() { echo "$input" | jq -r "$1 // empty" 2>/dev/null; }
# State for the hyprbars pill (winsnap CClaudeDeco): model id, name, effort and permission mode, one
# file per Claude process ($PPID). The mode is not in the JSON; the last "permission-mode" entry of the
# transcript has it.
if [ -n "$XDG_RUNTIME_DIR" ]; then
    mkdir -p "$XDG_RUNTIME_DIR/claudebar"
    cb_mode="default"
    if [ -f "$(j '.transcript_path')" ]; then
        cb_found="$(tail -c 1000000 "$(j '.transcript_path')" | grep -o '"type":"permission-mode","permissionMode":"[A-Za-z]*"' | tail -n 1 | sed 's/.*:"//; s/"$//')"
        [ -n "$cb_found" ] && cb_mode="$cb_found"
    fi
    printf '%s\t%s\t%s\t%s' "$(j '.model.id')" "$(j '.model.display_name')" "$(j '.effort.level')" "$cb_mode" \
        > "$XDG_RUNTIME_DIR/claudebar/$PPID.tmp" && mv -f "$XDG_RUNTIME_DIR/claudebar/$PPID.tmp" "$XDG_RUNTIME_DIR/claudebar/$PPID"
fi

model="$(j '.model.display_name')"; [ -n "$model" ] || model="$(j '.model.id')"; [ -n "$model" ] || model="?"
cwd="$(j '.workspace.current_dir')"; [ -n "$cwd" ] || cwd="$(j '.cwd')"
pct="$(j '.context_window.used_percentage')"; pct="${pct%%.*}"; pct="${pct:-0}"
tin="$(j '.context_window.total_input_tokens')"; tin="${tin:-0}"
tout="$(j '.context_window.total_output_tokens')"; tout="${tout:-0}"
ms="$(j '.cost.total_duration_ms')"; ms="${ms%%.*}"; ms="${ms:-0}"
added="$(j '.cost.total_lines_added')"; added="${added:-0}"
removed="$(j '.cost.total_lines_removed')"; removed="${removed:-0}"
transcript="$(j '.transcript_path')"

repo=""; branch=""
if [ -n "$cwd" ]; then
    top="$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null)"
    if [ -n "$top" ]; then repo="$(basename "$top")"; else repo="$(basename "$cwd")"; fi
    branch="$(git -C "$cwd" branch --show-current 2>/dev/null)"
    if [ -z "$branch" ] && [ -n "$top" ]; then
        sha="$(git -C "$cwd" rev-parse --short HEAD 2>/dev/null)"
        [ -n "$sha" ] && branch="detached@$sha"
    fi
fi

# File and last action: most recent tool use in the transcript
file=""; action=""
if [ -n "$transcript" ] && [ -f "$transcript" ]; then
    last="$(tail -n 300 "$transcript" | jq -R 'fromjson? // empty' | jq -cs '
        [.[] | select(.type=="assistant") | .message.content[]? | select(.type=="tool_use")] | last // empty')"
    if [ -n "$last" ]; then
        name="$(echo "$last" | jq -r '.name')"
        fp="$(echo "$last" | jq -r '.input.file_path // empty')"
        [ -n "$fp" ] && file="$(basename "$fp")"
        case "$name" in
            Bash) action="Bash: $(echo "$last" | jq -r '.input.command' | tr -s '[:space:]' ' ')" ;;
            Grep|Glob) action="$name: $(echo "$last" | jq -r '.input.pattern')" ;;
            WebSearch) action="WebSearch: $(echo "$last" | jq -r '.input.query')" ;;
            *) action="$name" ;;
        esac
        [ "${#action}" -gt 45 ] && action="${action:0:44}…"
    fi
fi
if [ -z "$file" ] && [ -n "$cwd" ]; then
    st="$(git -C "$cwd" status --porcelain 2>/dev/null | head -n 1)"
    [ -n "$st" ] && file="$(basename "${st:3}")"
fi

e=$'\033'
reset="$e[0m"; dim="$e[2m"; cyan="$e[36m"; magenta="$e[35m"; green="$e[32m"; red="$e[31m"; yellow="$e[33m"
colorof() { if [ "$1" -ge 80 ]; then echo "$red"; elif [ "$1" -ge 50 ]; then echo "$yellow"; else echo "$green"; fi; }
bar() { # $1=percentage
    local w=10 f=$(( $1 * 10 / 100 )) out="" i
    [ "$f" -gt "$w" ] && f=$w
    for ((i = 0; i < f; i++)); do out+="█"; done
    for ((i = f; i < w; i++)); do out+="░"; done
    echo "$out"
}

total=$(( ${tin%%.*} + ${tout%%.*} ))
if   [ "$total" -ge 1000000 ]; then tokens="$(awk -v n="$total" 'BEGIN{printf "%.1fM", n/1000000}')"
elif [ "$total" -ge 1000 ];    then tokens="$(awk -v n="$total" 'BEGIN{printf "%.1fk", n/1000}')"
else tokens="$total"; fi

secs=$(( ms / 1000 )); h=$(( secs / 3600 )); m=$(( (secs % 3600) / 60 )); s=$(( secs % 60 ))
if [ "$h" -gt 0 ]; then dur="${h}h${m}m"; elif [ "$m" -gt 0 ]; then dur="${m}m${s}s"; else dur="${s}s"; fi

sep="${dim} │ ${reset}"

# Usage limits. A session only learns them from its own last API response, so an idle one keeps
# old numbers: every session shares the newest values through one cache file per window.
limits_dir="${XDG_CACHE_HOME:-$HOME/.cache}/claude-statusline"
now="$(date +%s)"
limit() { # $1 = five_hour | seven_day; prints "<used %> <resets_at>", nothing without data
    local f="$limits_dir/$1" new_pct new_at old_pct="" old_at=""
    new_pct="$(j ".rate_limits.$1.used_percentage | numbers | round")"
    new_at="$(j ".rate_limits.$1.resets_at | numbers | floor")"
    [ -f "$f" ] && read -r old_pct old_at < "$f"
    case "$old_pct$old_at" in *[!0-9]*) old_pct=""; old_at="" ;; esac
    if [ -n "$new_pct" ] && [ -n "$new_at" ]; then
        # a later reset is a newer window; inside one window the usage only grows
        if [ -z "$old_at" ] || [ "$new_at" -gt $(( old_at + 60 )) ] ||
            { [ "$new_at" -ge $(( old_at - 60 )) ] && [ "$new_pct" -gt "$old_pct" ]; }; then
            old_pct="$new_pct"; old_at="$new_at"
            mkdir -p "$limits_dir" && printf '%s %s\n' "$old_pct" "$old_at" > "$f.$$" && mv -f "$f.$$" "$f"
        fi
    fi
    [ -n "$old_at" ] && echo "$old_pct $old_at"
}
usage() { # $1 = window; prints "<bar> <pct>% | resets in <time>" with fixed widths
    local used at left txt="--"
    read -r used at <<< "$(limit "$1")"
    [ -n "$at" ] || return 0
    left=$(( at - now ))
    if [ "$left" -le 0 ]; then
        used=0 # the window has reset: 0 until a session gets fresh data
    elif [ "$left" -ge 86400 ]; then
        txt="$(( left / 86400 ))d$(( (left % 86400) / 3600 ))h"
    elif [ "$left" -ge 3600 ]; then
        txt="$(( left / 3600 ))h$(( (left % 3600) / 60 ))m"
    else
        txt="$(( left / 60 ))m"
    fi
    echo "$(colorof "$used")$(bar "$used") $(printf '%3s' "$used")%${reset}${sep}resets in $(printf '%-6s' "$txt")"
}

parts1=()
fh="$(usage five_hour)"
[ -n "$fh" ] && parts1+=("$fh")
if [ -n "$repo" ]; then
    r="󰉋 $repo"; [ -n "$branch" ] && r+=" ($branch)"
    parts1+=("$r")
fi

parts2=()
wk="$(usage seven_day)"
[ -n "$wk" ] && parts2+=("$wk")
[ -n "$file" ] && parts2+=("󰈔 $file")

join() { local IFS=$'\x1f'; local out="$*"; echo "${out//$'\x1f'/$sep}"; }

parts3=("${magenta}${model}${reset}")
parts3+=("ctx $(colorof "$pct")${pct}%${reset}")
[ -n "$action" ] && parts3+=("󱐋 $action")
parts3+=("${green}+${added}${reset} ${red}-${removed}${reset}")
parts3+=("${cyan}${tokens} tok${reset}")
# Prompt cache of the last API call (current_usage is null before the first one)
cread="$(j '.context_window.current_usage.cache_read_input_tokens')"; cread="${cread:-0}"
cwrite="$(j '.context_window.current_usage.cache_creation_input_tokens')"; cwrite="${cwrite:-0}"
cnew="$(j '.context_window.current_usage.input_tokens')"; cnew="${cnew:-0}"
ctotal=$(( cread + cwrite + cnew ))
if [ "$ctotal" -gt 0 ]; then
    hit=$(( cread * 100 / ctotal ))
    if [ "$hit" -ge 90 ]; then cc="$green"; elif [ "$hit" -ge 70 ]; then cc="$yellow"; else cc="$red"; fi
    parts3+=("cache ${cc}${hit}%${reset}")
fi
parts3+=("󰔛 $dur")

[ "${#parts1[@]}" -gt 0 ] && join "${parts1[@]}"
[ "${#parts2[@]}" -gt 0 ] && join "${parts2[@]}"
join "${parts3[@]}"