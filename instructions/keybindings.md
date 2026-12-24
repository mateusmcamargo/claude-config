# Shortcuts in use

List of the shortcuts configured on Mateus's machines. Update this file whenever a shortcut is created, changed or removed.

## Hyprland (system)

`SUPER` is the Windows key.

| Shortcut | Action |
|---|---|
| `SUPER+Q` | Opens the terminal (kitty) |
| `SUPER+E` | Opens the file manager (Thunar) |
| `SUPER+F` | Opens Firefox |
| `SUPER+SHIFT+F` | Opens a new Firefox private window |
| `SUPER` (tap and release, with no other key) | Opens/closes the waydeck: panel that slides from under the waybar with sections for apps, search, recent files and system information |
| `SUPER+R` | Opens the application menu (rofi, with folders; Tab/Shift+Tab switches folder) |
| `SUPER+/` (also `/` on the numeric keypad or `SUPER+AltGr+Q`) | Opens the shortcut sheet (rofi, with filter; a vidro panel on the glass themes); repeating closes it |
| `SUPER+C` | Same as `ALT+F4`: closes the focused window; with no window on the visible workspace, opens the power menu |
| `ALT+F4` | Closes the focused window; with no window on the visible workspace, opens the power menu |
| `SUPER+M` | Ends the session |
| `SUPER+L` | Locks the screen (hyprlock) |
| `SUPER+V` | Toggles the window between floating and snapped (winsnap plugin) |
| `SUPER+SHIFT+V` | Clipboard history; the chosen item is pasted into the active window |
| `SUPER+SHIFT+ALT+V` | Deletes an item from the clipboard history |
| `SUPER+SHIFT+W` | Restarts the saved wallpaper (image or ASCII scene, `vitral --restore desktop`) |
| `SUPER+W` | Opens/closes vitral: bottom strip to choose the wallpaper of the desktop, lock, greeter and GRUB |
| `SUPER+P` | Opens/closes the palette: bottom strip with previews of the themes (archangel, alucard, eink, nord, goldengate, goldengate-dark); Enter applies via `theme.py apply --reload` |
| `SUPER+Z` | Opens/closes WhatsApp (ZapAngel), same as the waybar icon |
| `SUPER+J` | Toggles the split (dwindle layout) |
| `SUPER+arrows` | Move and snap the focused window, as in Windows (table below); they do not change the focus. With winsnap off (waybar menu), they move the focus between windows (Hyprland default) |
| `SUPER+SHIFT+left` / `SUPER+SHIFT+right` | Moves the window to the previous / next workspace (with or without winsnap) |
| `SUPER+1..0` | Goes to workspace 1 to 10 |
| `SUPER+SHIFT+1..0` | Moves the window to workspace 1 to 10 |
| `SUPER+-` (or `-` on the numeric keypad) | Goes to the minimalspace (workspace named `minimal`, cyan, no effects); repeating returns to the previous workspace |
| `SUPER+=` (or `+` on the numeric keypad) | Goes to the chillspace (workspace named `chill`, pink, translucent bar); repeating returns to the previous workspace |
| `SUPER+S` | Opens Spotify |
| `SUPER+N` | New sticky note (Feather), near the cursor |
| `SUPER+SHIFT+N` | Shows or hides all sticky notes |
| `SUPER+SHIFT+S` | Screenshot of an area (mouse selection) |
| `Print` / `SUPER+Print` | Screenshot of the focused monitor |
| `ALT+Print` | Screenshot of the active window |
| `SUPER+SHIFT+R` | Records the screen (drag = area, click = whole monitor); again to stop |
| `SUPER+SHIFT+C` | Color picker: click copies the color under the cursor in hex; Esc or repeating cancels |
| `ALT+TAB` / `ALT+SHIFT+TAB` | As in Windows, only windows of the current workspace (and its minimized ones): a quick tap returns to the previous window; holding ALT shows the list, TAB/arrows move, SHIFT+TAB goes back, releasing ALT chooses, Esc cancels |
| `SUPER+Escape` | Only during the ALT+TAB list: leaves the "switcher" submap if it gets stuck |
| `SUPER+TAB` / `SUPER+SHIFT+TAB` | Next / previous workspace with windows |
| `SUPER+mouse wheel` | Switches workspace |
| `SUPER+left button` / `SUPER+right button` | Moves / resizes the window |
| Media, volume and brightness keys | Control the player, the volume and the brightness, with an on-screen notice |

### SUPER+arrows (winsnap plugin)

| Window state | `SUPER+left` | `SUPER+right` | `SUPER+up` | `SUPER+down` |
|---|---|---|---|---|
| Floating | Left half | Right half | Full screen | Minimizes |
| Full screen | Left half | Right half | No effect | Floating, 1/4 of the screen, centered |
| Left half | No effect | Returns to the previous floating position | Top left quarter | Bottom left quarter |
| Right half | Returns to the previous floating position | No effect | Top right quarter | Bottom right quarter |
| Top quarter | Quarter beside it | Quarter beside it | Full screen | Half on the same side |
| Bottom quarter | Quarter beside it | Quarter beside it | Half on the same side | Floating, 1/4 of the screen, centered |

Right after minimizing with `SUPER+down`, `SUPER+up` restores the window, as long as the focus has not moved to another window.

Picture-in-Picture windows never snap, so they keep the ratio of the video: only `SUPER+down` (minimize) and the restore work on them.

## Glass themes (`goldengate`, `goldengate-dark`)

With the `vidro` shell in place of the waybar. The shortcuts of the other sections still apply; what changes:

| Shortcut | Action |
|---|---|
| `SUPER` (tap and release) or `SUPER+SHIFT+space` | Apps grid (in place of the waydeck) |
| `SUPER+space` | Spotlight |
| `SUPER+R` | Spotlight on the Apps tab, with the same apps and folders as the rofi menu (`Tab`/`Shift+Tab` switches folder) |
| `SUPER+A` | Mission Control |
| `SUPER+,` | Settings (System Settings) |
| `SUPER+/` | Shortcut sheet in a glass panel: typing filters, `Up`/`Down` scroll, `Esc` closes |
| `SUPER+SHIFT+V` | Clipboard history in Spotlight: `Enter` or click pastes the item into the active window |
| `SUPER+SHIFT+ALT+V` | The same list, to delete: `Enter` or click deletes the item and the list stays open |
| `SUPER+ALT+A/W/B/D/E` | Control Center on the module: sound, Wi-Fi, Bluetooth, display, battery |
| `SUPER+ALT+N` / `SUPER+ALT+C` | Notification Center (with calendar and weather) |
| `SUPER+ALT+S/P/F/G/U` | Menu in the bar: system, processes, notes, GitHub, updates |
| `SUPER+ALT+O` | Settings, login items |

The shortcuts call `~/.local/bin/shellctl <target>`, which sends to the shell of the applied theme: `deck`,
`spotlight`, `apps`, `mission`, `settings`, `notif`, `power`, `menu <name>`, `keys`, `clip [delete]` and
`osd <volume|brightness|mic>`.
In Mission Control: click focuses the window, dragging to a Space moves it, "+" opens the next one. With a bar
menu open, `Left`/`Right` switch menus. In Spotlight, `CTRL+1..4` switch tabs.

| Gesture or click | Effect |
|---|---|
| Traffic lights in the Firefox bar | Red closes, yellow minimizes, green toggles between floating and snapped; double click on the bar does the same as green |
| Three fingers up | Mission Control |
| Three fingers down | Closes Mission Control, or shows the app's windows |
| Four-finger pinch | Apps grid |
| Bar logo | System menu (About, Settings, force quit, power) |
| App name / "Window" / "Help" | Menus of the app, of the focused window and of help |
| Icons on the right of the bar | Extra menus, Spotlight and Control Center |
| "Edit Menu Bar" at the end of the Control Center | Chooses which icons show on the right of the bar; `Left` goes back |
| Dynamic Island (center of the bar) | Opens the controls of the recording or the music; `Esc` or a click outside closes |
| Live Activity (capsule on the right of the bar) | Opens the same controls in a panel; again, or `Esc`, closes |
| Dragging an icon on the right of the bar | Reorders (Spotlight, Control Center and the clock stay fixed at the end) |
| Clock | Notification Center |
| Arrows or scrolling over the Notification Center calendar | Navigates through the months; the dot returns to the current month |
| Arrows, scrolling or digits in a time field of the Settings | Adjust the hour or the minutes (arrows and scrolling: minutes in steps of 15) |
| Click / drag on the screenshot thumbnail (bottom right corner) | Opens it in satty / drops the file on an app; the X, right or middle click dismiss it, hovering keeps it on the screen |
| `CTRL+Y` on a file in Spotlight, or "Quick Look" in Thunar's context menu | Quick Look; there: `Space`/`Esc` closes, `Enter` opens the file, `Left`/`Right` switch files, `Up`/`Down` scroll, `P` pauses |
| Click on a Dock icon | Opens the app or brings its most recent window (does not cycle between windows); middle click opens another |
| Right click on a Dock icon | App menu (windows, open, "Options" with pinning and showing in the files, hide, close) |
| Dragging a Dock icon | Reorders; outwards removes; an open app dragged among the pinned ones is pinned (Thunar always stays first) |
| Right click on a widget | Widget menu: size (small, medium, large) and "Remove widget" (on the other themes the right click removes directly) |
| Dragging a widget | Free position; snaps to the neighbors and to the middle of the screen, with lines and an outline of the destination; dropping it on the circle with the X, at the bottom center, removes it |
| Dragging a widget from the list (`SUPER+P`, Widgets tab, or desktop menu → Widgets) to the screen | Adds the widget where it is dropped; `Esc`, dropping on the list or on the circle with the X cancels |
| Click on the X in the corner of a widget (with the palette or the desktop menu list open) | Removes the widget |

## Desktop widgets

| Action | Effect |
|---|---|
| Right click on an empty area of the desktop | Desktop menu: "Widgets" (hovering opens the list beside it), wallpapers, themes, notes, screenshot, recording, terminal, files, lock, power; `Esc` or clicking outside closes it |
| Dragging on an empty area of the desktop (left button) | Selects the widgets under the rectangle; dragging one of them moves them all, middle or right click removes them all, clicking the desktop clears |
| Dragging a widget (left button, on the desktop) | Moves it on the grid; guides appear in the middle of the screen |
| Middle or right click on a widget | Removes the widget, with an animation (it comes back through `SUPER+P`, Widgets tab) |
| Hovering a square of the GitHub widget | Shows the day's contributions |

## Window title bar (hyprbars and winsnap)

| Action | Effect |
|---|---|
| Red button | Closes the window |
| Yellow button | Minimizes the window |
| Green button | Toggles between floating and snapped, keeping the position |
| Double click on the bar | Maximizes or restores |
| Middle click on the bar | Closes the window |
| Dragging the bar to the edge of the screen | Snaps to a half, a quarter or the whole screen |
| ☰ button (right of the bar) | Window menu: always on top, pin on all workspaces, move to workspace, snap, transparency, screenshot/record the window, information (click copies), force close |

## Waybar

Pattern of the icons with a menu (waytile): left click opens the menu **right away**, below the mouse; middle click and right click perform the quick action (turn on/off, mute, toggle). Clicking the icon again closes the menu. Double click has no function. Menus with a manager have "Open manager".

The bar sits **against the top of the screen**: throwing the mouse at the top edge already hits the icons.

**Tray**: the `‹` chevron to the left of the network icon holds GitHub, updates, processes, system, Bluetooth and brightness. Click opens the tray (the icons appear to the left of the chevron); another click closes it. While closed, the chevron color warns: red = CI failing or system critical, orange = system high, cyan = updates or something on GitHub, gray = all normal. The menus inside also open through the shortcuts below and through rows inside other menus ("Bluetooth" in Wi-Fi, "Display" in sound, "Processes" in system).

| Shortcut | Menu (opens in the right corner, below the icons; again closes it) |
|---|---|
| `SUPER+ALT+A` | Sound: outputs, inputs, mute, volume |
| `SUPER+ALT+W` | Wi-Fi and VPN |
| `SUPER+ALT+B` | Bluetooth |
| `SUPER+ALT+D` | Display: brightness, night light and schedule |
| `SUPER+ALT+E` | Battery and power profile |
| `SUPER+ALT+N` | Notifications |
| `SUPER+ALT+S` | System: CPU, RAM, disk, apps |
| `SUPER+ALT+P` | Processes: containers, emulators, servers |
| `SUPER+ALT+C` | Clock, calendar and weather forecast |
| `SUPER+ALT+F` | Feather notes |
| `SUPER+ALT+G` | GitHub: CI failing, reviews requested, your PRs, notifications |
| `SUPER+ALT+U` | System updates (pacman and AUR) |
| `SUPER+ALT+O` | Startup: session apps and boot services |

| Action | Effect |
|---|---|
| Scrolling over the volume icon (or brightness, in the tray) | Adjusts the value and shows the on-screen notice |
| Click on the volume icon | Sound menu: mute, volume, microphone, "Phone audio", choose output and input, "Fix audio" when the sound gets stuck, "Open manager" (pavucontrol), "Display" row |
| Middle or right click on the volume icon | Mutes |
| Click on the network icon | Wi-Fi menu: turn on/off, VPN (Proton, fastest server), networks with signal, connect (asks for the password if needed), disconnect, forget, "Open manager" (nmtui), "Bluetooth" row |
| Middle or right click on the network icon | Turns Wi-Fi on or off |
| Click on the chevron (tray) | Opens or closes the tray |
| Click on the system icon (heart, in the tray) | System menu: RAM, disk, CPU, NVIDIA GPU, fans, heaviest apps with Reset/Close/Force kill, "Open manager" (btop), "Processes" row |
| Right click on the system icon | Opens btop (again closes it) |
| Click on the Bluetooth icon (in the tray) | Bluetooth menu: turn on/off, paired devices, connect/disconnect, "Open manager" (blueman) |
| Middle or right click on the Bluetooth icon | Turns Bluetooth on or off |
| Click on the processes icon (in the tray) | Processes menu: start the stopped ones, stop and restart the running ones (containers); Containers, Emulators and Servers sections with actions per row |
| Middle or right click on the processes icon | Stops the running containers; starts the stopped ones when none is running |
| Click on a launcher in the center (Firefox, VSCodium, nvim, FilmCraft) | Focuses the app's window (further clicks cycle between its windows); only opens it if there is none |
| Middle click on a launcher | Opens a new window of the app |
| Click on the WhatsApp icon (green = unread messages) | Opens ZapAngel; again hides the window (it keeps receiving messages) |
| Click on the feather icon (Feather) | Notes menu: new note, "Show notes" switch, "All notes" and one row per note |
| Middle or right click on the feather icon | Shows or hides all notes (the icon stays gray while they are hidden) |
| Click on the brightness icon (in the tray) | Display menu: night light, temperature and schedule (sliders), brightness (slider) |
| Middle or right click on the brightness icon | Turns the night light on or off right away (the 19:00–07:00 schedule resumes at the next time) |
| Click on the camera (right) | Starts or stops the screen recording; right click cycles the audio: none → microphone → system |
| Click on the Claude Code mascot (left of the bar) | Opens Claude Code in a kitty (class `claude-code`) |
| Dragging a Claude Code mascot | It hangs from the pointer, all over the screen; released on an empty stretch of the bar it drops there, released below the bar it falls onto the title bar of the window underneath, or to the bottom edge of the screen (which becomes its home until the session closes); released over an icon, it stays attached until the pointer reaches an empty spot. Clicking without dragging opens Claude Code |
| Click on the battery icon | Battery menu: level and time remaining, power profile, consumption, health, charge limit, "Always on" |
| Middle or right click on the battery icon | Cycles the power profile: power-saver → balanced → performance |
| Click on the bell | Notifications menu: do not disturb, "Clear all", cards (the ✕ of each one deletes only that one; the Delete key too) |
| Middle or right click on the bell | Turns do not disturb on or off |
| Click on the clock (time · weather) | Clock menu: large ASCII clock, month calendar, full date and, scrolling, the weather forecast (current condition, next hours, next days) |
| Click on the GitHub icon (red = CI failing, cyan = review requested; disappears when there is nothing) | GitHub menu: open notifications, mark all as read, refresh; Failing CI, Review requested, Your pull requests and Notifications sections (choosing opens in the browser) |
| Middle or right click on the GitHub icon | Queries GitHub now |
| Click on the updates icon (disappears when there is nothing pending) | Updates menu: "Update system" (yay -Syu in kitty), "Check now", packages by source |
| Middle or right click on the updates icon | Checks for updates now |
| Microphone or screen icon (privacy) | Appears only while some app uses the microphone (orange) or shares the screen (red) |
| Click on the red button (power) | Power waytile: shut down, restart, lock, suspend, hibernate, log out (those that end the session, and hibernation, ask for a second choice) |
| Right click on any empty area of the bar | Settings waytile below the mouse: Reset waybar (restarts), Open btop, "Window snapping" switch (off = Hyprland's default autotiling, `SUPER+arrows` move the focus and `SUPER+V` toggles floating; on = winsnap); again closes it |

## Waydeck (apps panel, tap on SUPER)

| Action | Effect |
|---|---|
| Typing | Searches all installed apps and the recent files |
| `Up` / `Down` / `Tab` | Move through the search results; without a search, `Down` enters the icons |
| `Enter` / click | Opens the result or the app |
| Right click on a recent file | Opens the file's folder |
| `Esc` | Clears the search, then leaves edit mode, then closes |
| Pencil | Edit mode: section icon and color, title, order, delete (two clicks), "Add app", "New section" |
| Folder | Opens `~/.config/waydeck/sections` (one `.toml` file per section) |
| Clicking a window, `SUPER+R` or a waytile | Closes the waydeck |

## VSCodium

Same scheme as VS Code on Windows.

| Shortcut | Action |
|---|---|
| `ALT+up/down arrows` | Moves the line (editor default) |
| `ALT+SHIFT+up/down arrows` | Copies the line up/down |
| `CTRL+ALT+up/down arrows` | Adds a cursor above/below |
| `CTRL+Q` | Sidebar panel picker; with `CTRL` held, `Q` advances (does not close the program) |
| `CTRL+B` | Shows or hides the sidebar; when hiding, the focus returns to the editor |
| `CTRL+'` | Shows or hides the integrated terminal |
| `CTRL+SHIFT+'` | New integrated terminal |
| `CTRL+K CTRL+Z` | Zen mode |
| `CTRL+ALT+P` | Runs the Python file in the terminal |
| `SHIFT+ENTER` in the integrated terminal | Sends a new line (used by Claude Code) |

## Neovim

Leader = `Space` (which-key shows the options when the leader is typed). Hybrid scheme: vim motions plus the most used VSCodium shortcuts.

| Shortcut | Action |
|---|---|
| `ALT+up/down arrows` | Moves the line or the selection (normal, insert and visual modes) |
| `ALT+SHIFT+up/down arrows` | Copies the line or the selection |
| `CTRL+S` | Saves (all modes) |
| `CTRL+/` | Comments/uncomments the line or the selection |
| `CTRL+P` / `Space Space` | Finds a file (smart picker) |
| `CTRL+SHIFT+P` | Command palette |
| `CTRL+SHIFT+F` / `Space f g` | Searches the project |
| `CTRL+B` / `Space e` | Side file tree |
| `-` / `Space o` | Parent directory in oil (edits the directory as text) / floating oil |
| `CTRL+'` | Floating terminal (also leaves it) |
| `CTRL+,` / `Space a c` | Opens/closes Claude Code |
| `Shift+H` / `Shift+L` | Previous / next buffer (tabs) |
| `CTRL+H/J/K/L` | Moves the focus between windows |
| `Space b d` / `Space b o` | Closes the buffer / the other buffers |
| `Space \|` / `Space -` | Splits the window to the right / below |
| `Esc` (twice) in the terminal | Leaves terminal mode |
| `Space q q` | Quits everything |

### Code (LSP)

| Shortcut | Action |
|---|---|
| `gd` / `gD` / `gi` / `gy` / `gr` | Definition / declaration / implementations / type / references |
| `K` | Documentation under the cursor |
| `CTRL+K` (insert) | Signature help |
| `F2` / `Space c r` | Renames the symbol |
| `CTRL+.` / `Space c a` | Code action |
| `Space c f` | Formats (also on save; `Space u f` turns it on/off) |
| `Space c s` / `Space c S` | Symbols of the file / of the project |
| `Space c d` | Line diagnostic |
| `Space x x` / `Space x X` | Diagnostics of the file / of the project |
| `Enter` in completion | Accepts; `CTRL+Space` opens; `Tab` jumps between snippet fields |
| `]h` / `[h` | Next / previous changed hunk (git) |
| `gsa` / `gsd` / `gsr` | Adds / removes / replaces delimiters (surround) |

### Search, git, debug

| Shortcut | Action |
|---|---|
| `Space f f/b/r/p/h/k/d/u` | Files / buffers / recent / projects / help / shortcuts / diagnostics / undo history |
| `Space f w` | Word under the cursor in the project |
| `Space /` | Search in the buffer |
| `Space g g` | Lazygit |
| `Space g d` / `Space g H` / `Space g q` | Repository diff / file history / closes the diffview |
| `Space g h s/r/p/b` | Stage / reset / preview / blame of the hunk |
| `F5` / `Shift+F5` | Starts or continues / stops debugging |
| `F9` / `F10` / `F11` / `Shift+F11` | Breakpoint / step over / into / out |
| `Space d u` / `Space d e` | Debug panel / evaluates the expression |

### Claude Code (claudecode.nvim)

| Shortcut | Action |
|---|---|
| `Space a f` | Focuses Claude |
| `Space a r` / `Space a C` | Resumes a session / continues the last one |
| `Space a b` | Adds the current file to the context |
| `Space a s` (visual) | Sends the selection; in the tree/oil, adds the file |
| `Space a a` / `Space a d` | Accepts / rejects the proposed diff |

### Java and Arduino

| Shortcut | Action |
|---|---|
| `Space j o/v/c/m` | Organizes imports / extracts variable / constant / method |
| `Space j t` / `Space j n` | Runs the class tests / the nearest test |
| `Space j r` | Restarts jdtls |
| `Space r c` / `Space r u` | Arduino: compiles / compiles and uploads |
| `Space r m` | Arduino: serial monitor |
| `Space r b` / `Space r p` / `Space r l` | Arduino: chooses board / port / installs library |

### UI

| Shortcut | Action |
|---|---|
| `Space u h` / `Space u n` / `Space u c` | Inlay hints / notification history / color schemes |

## Pixelangel (sprite editor, ~/code/pixelangel)

| Shortcut | Action |
|---|---|
| `M` / `V` | Rectangular selection / move |
| `B` / `E` / `G` | Pencil / eraser / bucket |
| `L` / `U` / `I` | Line / rectangle / eyedropper |
| `SHIFT` while dragging | Line locks to 0°/45°/90°; rectangle and selection become squares |
| Dragging inside the selection (selection tool) | Moves the selected pixels |
| `CTRL+A` / `CTRL+D` / `Delete` | Selects all / clears the selection / deletes the selected pixels |
| `SHIFT+N` / `CTRL+J` / `CTRL+E` | New layer / duplicates the layer / merges with the one below |
| `CTRL+SHIFT+up` / `CTRL+SHIFT+down` | Moves the active layer up / down |
| `ALT+up` / `ALT+down` | Activates the layer above / below |
| `F2`, double click on the layer | Layer properties (name, opacity) |
| `Left` / `Right`, `Home` / `End` | Previous / next frame, first / last |
| `Enter` | Plays / stops the animation (looping over the current frame's tag, if any) |
| `ALT+N` / `ALT+SHIFT+N` / `ALT+C` | New frame (copy) / new empty frame / deletes the frame |
| `CTRL+SHIFT+left` / `CTRL+SHIFT+right` | Moves the active frame left / right |
| `F3` | Onion skin (previous frame in pink, next in cyan) |
| Double click on the frame number | Frame properties (duration) |
| `SHIFT`+click on the frame numbers | Selects a range of frames (used by the new tag) |
| `ALT+T` | New tag over the selected frames |
| Click / double click on a tag | Selects its frames / tag properties |
| Left / right click | Paints with the foreground / background color |
| `ALT+click` | Picks the color with any tool |
| `X` | Swaps the foreground and background colors |
| `[` / `]` | Decreases / increases the brush |
| Scrolling, `+` / `-` | Zoom at the pointer |
| `1` / `0` | Actual size / fit to screen |
| Middle button dragging, `Space`+drag | Moves the view |
| `CTRL+'` | Turns the pixel grid on/off |
| `CTRL+Z` / `CTRL+SHIFT+Z`, `CTRL+Y` | Undoes / redoes |
| `CTRL+N` / `CTRL+O` / `CTRL+S` / `CTRL+SHIFT+S` | New / open / save (.pxa) / save as |
| `CTRL+SHIFT+E` | Exports the current frame as PNG |
| `CTRL+SHIFT+G` | Exports an animated GIF (all frames or one tag, with scale) |
| `CTRL+Q` | Closes (asks if there are unsaved changes) |
| `Esc` | Cancels the drag in progress (stroke, selection, move) |

## Vitral (wallpaper browser, ~/code/vitral)

| Shortcut | Action |
|---|---|
| `Tab` / `SHIFT+Tab`, `1`..`4` | Switches the tab: Desktop, Lock, Greeter, GRUB |
| `left` / `right` or `h` / `l`, `Home` / `End` | Navigate along the strip (on Desktop, already applied as a preview) |
| `Enter` / double click | Confirms: writes the choice to the tab's target |
| `Esc` / click outside the strip | Closes and returns to the saved desktop wallpaper |
| `/` | Filters by name |
| `p` (Lock tab) | Closes and runs hyprlock to test |
| Click / scrolling | Selects / scrolls the strip |

## Other programs

| Program | Shortcut or action | Effect |
|---|---|---|
| Firefox | `CTRL+Q` | Disabled (does not close the browser) |
| Thunar | Context menu | Open Terminal Here, Open in Neovim, Copy Path, Open as Root, Edit as Root |
| kitty | `CTRL+SHIFT+V` | Pastes |
| Clawd (mascots app) | `1` / `2` / `3`, `q` or `Esc` | claudes / personalities / behavior tabs; closes |

## Feather (sticky notes)

Shortcuts inside a note (`SUPER+N` and `SUPER+SHIFT+N` are in the Hyprland section).

| Shortcut | Action |
|---|---|
| `CTRL+N` | New note |
| Middle click on the header | Closes the note (it stays saved) |
| `CTRL+W` | Closes the note (it stays saved; reopens through "All notes" or the waybar menu) |
| `CTRL+D` | Deletes the note (goes to the trash, with undo) |
| `CTRL+B` / `CTRL+I` / `CTRL+SHIFT+X` | Bold / italic / strikethrough on the selection |
| `CTRL+L` | Toggles the checkbox of the line (`- [ ]` / `- [x]`) |
| `CTRL+SHIFT+L` | Toggles the `- ` list marker of the line |
| `CTRL+Z` / `CTRL+SHIFT+Z` | Undoes / redoes |
| `CTRL+F` | Opens "All notes" with the focus on the search |
| `Esc` | Takes the focus off the text (in "All notes": clears the search, then closes) |
| `Enter` in a list | Continues the list; on an empty list line removes the marker |
| Click on `[ ]` / `[x]` | Toggles the box without moving the cursor |
| `CTRL`+click on a link | Opens the link |
| Double click on the header | Collapses or expands the note |
| Dragging the header / the bottom right corner | Moves / resizes (`SUPER`+mouse buttons also work) |
| `@ 18:00` or `@ 2026-11-12 09:00` on a line | Reminder: orange notification at the time; clicking opens the note |