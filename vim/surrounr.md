Local Qwen4 with Duck MCP said:

## Short answer

Surround in IdeaVim is the emulated **vim-surround** plugin. It isn't active out of the box — you have to switch it on, then use the usual `y`/`c`/`d` sequences.

**1. Enable it** in `~/.ideavimrc`:

```vim
set surround
```

or the newer plug-in syntax:

```vim
Plug 'tpope/vim-surround'
```

Then run `:source ~/.ideavimrc` (or restart the IDE). You can disable it again with `set nosurround`.

## 2. The key sequences

| Sequence | What it does | Example |
|---|---|---|
| `ys{motion}{char}` | Surround **what the motion covers** | `ysiw"` → wraps the word under the cursor in `"…"`; `ys$)` → to end of line in parens; `ys2j` etc. |
| `yss{char}` | Surround the **whole current line** | `yss)` → `(...)` around the line; `yss<` for tags |
| `cs{old}{new}` | **Change** surrounding pair | `cs"'` → swaps `"…"` for `'…'`; `cs([` → brackets |
| `ds{char}` | **Delete** a surrounding pair | `ds"` removes the quotes; `ds)` removes parens |
| `S{char}` (Visual mode) | Surround the **visual selection** | `vipS"` |
| `[count]ys…` / `]`/`[` tag jumps | Inside tags, `]`/`[` navigate | `ysiw<em>` then `<cr>` for tag prompts |

Repeated pairs nest naturally: `ysiw"` then `ysiw'` gives `'<word>'`.

## Notes / gotchas

- `yss` on a line: because IntelliJ inserts auto-closing pairs, some setups need `yss)` + handling of the extra closing bracket — if you get doubled closers, the auto-close settings (`Editor | General | Smart Keys`) are usually the culprit, not surround.
- The emulated plugins (surround, commentary, easymotion, targets, anyobject, etc.) are documented on the JetBrains IdeaVim wiki under "IdeaVim Plugins" — if you also want `targets.vim` text objects (`da`, `ci(`, etc.), enable them the same way; they compose nicely with surround.
- If `ys` does nothing, the plugin is simply not enabled — check `~/.ideavimrc` is actually being loaded (the IdeaVim status-bar widget has an option to open it).
