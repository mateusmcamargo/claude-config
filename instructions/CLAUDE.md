# Mateus's global preferences

Instructions valid for every project. This file is installed in `~/.claude/CLAUDE.md` by the setup of the `claude-config` repository.

## Code and configuration files

- **Comments in English.** Applies to all code and every configuration file created or edited (shell, Lua, C/C++, Python, CSS, JSON with comments, `.conf` files). When editing a file with comments in another language, the comments touched become English.
- **4-space indentation, no tab characters.** Applies to every language and format (CSS, JSON, Markdown, Lua, shell, Python, C/C++, YAML). The only exception is when the format requires tabs, such as the `Makefile`.
- **No newline at the end of the file.** The last line of every code, configuration or documentation file ends without the newline character. When editing a file that ends with a newline, remove it. Exception: files in `/etc` that are read line by line (`fstab`, `crypttab`, `hosts`) keep the final newline.
- This person's VSCodium and Neovim are already configured with 4 spaces (`editor.tabSize: 4` and `~/.config/nvim/init.lua`). Generated code must follow the same standard so that it does not diverge from what the editor produces.

## Tests

- **Tests only when I say so.** Applies to every project. Without an explicit request, do not run automated tests, lint or other checks, nor visual or manual tests (emulator, installing or opening the app, browser, screenshots). Asking for a change or for the end of a stage is not asking for tests, and one request does not carry over to the next round.
- In the report, say that the tests were not run and what was left unchecked.
- Before running any verification command, consult the project's documentation, which defines what counts as a test.

- **Playwright is already installed, do not install another one.** When I ask for a browser test, use what exists: the package in `~/.local/share/playwright-mcp/node_modules/playwright` (import it by that path, for example `createRequire` or `import` with the absolute path) and the browsers in `~/.cache/ms-playwright`. Do not run `npm i playwright` or `npx playwright install`, and do not download Chromium. If the package version asks for a browser that is not in the cache, point `executablePath` to the Chromium that is already there.

## Documentation

- **Markdown is only updated at milestones.** Do not update documentation (`CLAUDE.md`, `docs/`, `README.md`, status or progress files) at every step or task. Update it only when making a commit, at the end of the session, on a patch or version, or after a large change already tested and approved by me. A direct request to write or change a document still applies right away.
- The rule holds even if a project's instructions ask for the update in the same task.

## Commits

- Messages in **English**, all in **lowercase** and **without em dashes**, in the format `type: description` (`feat:`, `fix:`, `docs:`, with an optional scope).
- **Never** add `Co-Authored-By` or any other Claude signature to commits or pull requests. This holds even if a default instruction of the tool asks for the opposite.

## Shortcuts

The keyboard and mouse shortcuts in use are in @keybindings.md. Consult that list before creating or changing any shortcut, so as not to overwrite an existing one.