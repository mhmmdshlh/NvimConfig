# Keymaps

Daftar lengkap keymap dari konfigurasi Neovim ini, dikelompokkan per mode lalu per kategori.

- `leader` = `Space`.
- Format: `Key` lalu aksi yang dijalankan.
- Diambil dari dump runtime, jadi termasuk mapping bawaan Neovim dan plugin.
- Kategori dikelompokkan otomatis dari deskripsi mapping, jadi batas antar kategori bisa sedikit meleset.

## Arti mode

| Mode | Arti |
| --- | --- |
| `n` | Normal mode |
| `i` | Insert mode |
| `v` | Visual + Select (gabungan `x` dan `s`) |
| `x` | Visual mode |
| `s` | Select mode |
| `o` | Operator-pending (setelah `d`, `c`, `y`) |
| `c` | Command-line (setelah `:`, `/`, `?`) |
| `t` | Terminal mode |
| `!` | Insert + Command-line (`map!`) |
| `a` | Semua mode sekaligus (agregat, `a` = `""`) |

## Kenapa ada key yang tampak sama?

1. Mode `a` adalah gabungan semua mode, jadi satu key muncul sekali per mode asalnya.
2. Mode `v` adalah gabungan `x` + `s`, jadi mapping keduanya tercatat juga di `v`.
3. `leader` adalah `Space`, sehingga `leader e` bisa terlihat mirip `e` biasa.

Dalam satu mode asli, Neovim hanya menyimpan satu mapping aktif per key; yang terakhir didefinisikan yang menang.

## Normal mode (`n`)

292 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `leader lD` | Diagnostics |
| `leader lH` | Signature help |
| `leader lI` | None-ls information |
| `leader lL` | LSP restart |
| `leader lR` | Hover references |
| `leader lS` | Search symbol in workspace |
| `leader la` | LSP code action |
| `leader ld` | Hover diagnostics |
| `leader lf` | Format buffer |
| `leader lh` | Hover help |
| `leader li` | LSP information |
| `leader ll` | LSP codelens run |
| `leader lm` | Hover man |
| `leader lr` | Rename current symbol |
| `leader ls` | Search symbol in buffer |
| `leader ud` | LSP Diagnostics [g] |
| `K` | vim.lsp.buf.hover() |
| `[D` | Jump to the first diagnostic in the current buffer |
| `[d` | Jump to the previous diagnostic in the current buffer |
| `[d` | Previous diagnostic |
| `]D` | Jump to the last diagnostic in the current buffer |
| `]d` | Jump to the next diagnostic in the current buffer |
| `]d` | Next diagnostic |
| `gD` | Goto declaration of current symbol |
| `gH` | Signature help |
| `gI` | Goto implementation of current symbol |
| `gO` | vim.lsp.buf.document_symbol() |
| `gS` | Search symbol in workspace |
| `gT` | Goto definition of current type |
| `gd` | Goto definition of current symbol |
| `gh` | Hover help |
| `gl` | Hover diagnostics |
| `gm` | Hover man |
| `gr` | References of current symbol |
| `gra` | vim.lsp.buf.code_action() |
| `gri` | vim.lsp.buf.implementation() |
| `grn` | vim.lsp.buf.rename() |
| `grr` | vim.lsp.buf.references() |
| `grt` | vim.lsp.buf.type_definition() |
| `grx` | vim.lsp.codelens.run() |
| `gs` | Search symbol in buffer |

### Git

| Key | Action |
| --- | --- |
| `leader gC` | Git commits (current file) |
| `leader gL` | View full Git blame |
| `leader gP` | Open in github  |
| `leader gS` | Stage Git buffer |
| `leader gb` | Git branches |
| `leader gc` | Git commits (repository) |
| `leader gd` | View Git diff |
| `leader gh` | Reset Git hunk |
| `leader gl` | View Git blame |
| `leader gp` | Preview Git hunk |
| `leader gr` | Reset Git buffer |
| `leader gs` | Stage Git hunk |
| `leader gt` | Git status |
| `leader gu` | Unstage Git hunk |
| `[g` | Previous Git hunk |
| `]g` | Next Git hunk |

### Debug, terminal & task

| Key | Action |
| --- | --- |
| `leader Td` | Unit in debugger |
| `leader Tt` | Neotest summary |
| `leader dB` | Clear Breakpoints |
| `leader dC` | Conditional Breakpoint (S-F9) |
| `leader dE` | Evaluate Input |
| `leader dO` | Step Out (S-F11) |
| `leader dQ` | Terminate Session (S-F5) |
| `leader dR` | REPL |
| `leader db` | Step Into (F11) |
| `leader dc` | Start/Continue (F5) |
| `leader dh` | Debugger Hover |
| `leader do` | Step Back (S-F10) |
| `leader dp` | Pause |
| `leader dq` | Close Session |
| `leader dr` | Restart (C-F5) |
| `leader ds` | Run To Cursor |
| `leader du` | Debugger UI |
| `leader th` | Toggleterm horizontal split |
| `leader tt` | ToggleTerm float |
| `leader tv` | Toggleterm vertical split |
| `<C-'>` | terminal |
| `<C-F5>` | Debugger: Restart |
| `<F10>` | Debugger: Step Over |
| `<F11>` | Debugger: Step Into |
| `<F5>` | Debugger: Start |
| `<F7>` | terminal |
| `<F9>` | Debugger: Toggle Breakpoint |
| `<S-F10>` | Debugger: Step Back |
| `<S-F11>` | Debugger: Step Out |
| `<S-F5>` | Debugger: Stop |
| `<S-F9>` | Debugger: Conditional Breakpoint |

### AI & asisten

| Key | Action |
| --- | --- |
| `leader a` | Ask chatgpt |

### File explorer & markdown

| Key | Action |
| --- | --- |
| `leader Dp` | Markdown preview |
| `leader e` | Neotree |
| `leader i` | Aerial |
| `leader r` | File browser |

### Pencarian & file

| Key | Action |
| --- | --- |
| `leader Sf` | Search sessions |
| `leader f'` | Find marks |
| `leader f/` | Find words in current buffer |
| `leader f<CR>` | Resume previous search |
| `leader fB` | Find buffers |
| `leader fC` | Find commands |
| `leader fF` | Find files (no hidden) |
| `leader fH` | Find files in Home |
| `leader fW` | Find words in project (no hidden) |
| `leader fa` | Find nvim config files |
| `leader fb` | Find and replace word in buffer |
| `leader fc` | Find word under cursor in project |
| `leader ff` | Find all files |
| `leader fh` | Find help |
| `leader fk` | Find keymaps |
| `leader fm` | Find man |
| `leader fn` | Find notifications |
| `leader fo` | Find recent |
| `leader fp` | Find project |
| `leader fq` | Find macro history |
| `leader fr` | Find and replace word in project |
| `leader fs` | Find snippets |
| `leader ft` | Find themes |
| `leader fu` | Find in undo tree |
| `leader fv` | Find vim registers |
| `leader fw` | Find words in project |
| `leader fy` | Find yank history |
| `gx` | Open the file under cursor with a program |

### Buffer, tab & sesi

| Key | Action |
| --- | --- |
| `leader C` | Close buffer |
| `leader S.` | Load current directory session |
| `leader Sd` | Delete session |
| `leader Sl` | Load last session |
| `leader Ss` | Save this session |
| `leader bC` | Close all buffers |
| `leader b\` | Horizontal split buffer from tabline |
| `leader ba` | Write all changed buffers |
| `leader bb` | Select buffer from tabline |
| `leader bc` | Close all buffers except current |
| `leader bd` | Delete buffer from tabline |
| `leader bl` | Close all buffers to the left |
| `leader br` | Close all buffers to the right |
| `leader bse` | Sort by extension (buffers) |
| `leader bsi` | Sort by buffer number (buffers) |
| `leader bsm` | Sort by modification (buffers) |
| `leader bsp` | Sort by full path (buffers) |
| `leader bsr` | Sort by relative path (buffers) |
| `leader bw` | Close window |
| `leader b\|` | Vertical split buffer from tabline |
| `leader c` | Wipe buffer |
| `<S-PageDown>` | Page down exactly a 20% of the total size of the buffer |
| `<S-PageUp>` | Page up exactly 20% of the total size of the buffer |
| `<Tab>` | FIX: Prevent TAB from behaving like <C-i>, as they share the same internal code |
| `<lt>b` | Move buffer tab left |
| `>b` | Move buffer tab right |
| `[[` | Previous buffer |
| `[t` | Previous tab |
| `]]` | Next buffer |
| `]t` | Next tab |

### Jendela & split

| Key | Action |
| --- | --- |
| `<C-Down>` | Resize split down |
| `<C-H>` | Move to left split |
| `<C-J>` | Move to below split |
| `<C-K>` | Move to above split |
| `<C-L>` | Move to right split |
| `<C-Left>` | Resize split left |
| `<C-Right>` | Resize split right |
| `<C-Up>` | Resize split up |
| `<C-W>` | which-key-trigger |
| `<C-W><C-D>` | Show diagnostics under the cursor |
| `<C-W>d` | Show diagnostics under the cursor |
| `\` | Horizontal Split |
| `\|` | Vertical Split |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `0` | Go to the fist character of the line (aliases 0 to ^) |
| `<C-M>` | Hop to word |
| `<Plug>luasnip-delete-check` | LuaSnip: Removes current snippet from jumplist |
| `G` | G and go to the last position |
| `[i` | Go to indent scope top |
| `]i` | Go to indent scope bottom |
| `gg` | gg and go to the first position |
| `j` | Move cursor down |
| `k` | Move cursor up |

### Editing & text object

| Key | Action |
| --- | --- |
| `leader /` | Toggle comment line |
| `leader mr` | Compiler redo |
| `"` | which-key-trigger registers |
| `<C-A>` | Visually select all |
| `<C-D>` | Copy to clipboard and delete line |
| `<C-P>` | Paste from clipboard |
| `<S-F6>` | Compiler redo |
| `C` | Change without yanking |
| `X` | Delete before character without yanking it |
| `[` |  Add empty line above cursor |
| `]` |  Add empty line below cursor |
| `c` | Change without yanking |
| `gc` | Toggle comment |
| `gcc` | Toggle comment line |
| `x` | Delete character without yanking it |
| `zM` | Close all folds |
| `zN` | Fold region |
| `zR` | Open all folds |
| `zm` | Fold more |
| `zn` | Fold comments |
| `zp` | Peek fold |
| `zr` | Fold less |

### UI & toggle

| Key | Action |
| --- | --- |
| `leader ` | which-key-trigger |
| `leader TC` | Coverage signs (toggle) |
| `leader uA` | Animations [g] |
| `leader uC` | CSS #colors [g] |
| `leader uF` | Autoformat [g] |
| `leader uH` | LSP inlay hints [b] |
| `leader uL` | Codelens [b] |
| `leader uN` | Notifications [g] |
| `leader uP` | Paste mode [g] |
| `leader uS` | Conceal [w] |
| `leader uT` | Tabulation [b] |
| `leader ua` | Autopairs [g] |
| `leader ub` | Background [g] |
| `leader uc` | Autocompletion [g] |
| `leader uf` | Autoformat [b] |
| `leader ug` | Signcolumn [w] |
| `leader uh` | Foldcolumn [w] |
| `leader ul` | Statusline [*] |
| `leader un` | Line numbers [w] |
| `leader up` | LSP signature [g] |
| `leader us` | Spellcheck [w] |
| `leader ut` | Tabline [g] |
| `leader uu` | URL highlight [g] |
| `leader uw` | Line wrap [w] |
| `leader uy` | Syntax highlight [b] |
| `leader uz` | Zen mode [g] |
| `'` | which-key-trigger marks |
| `<lt>` | which-key-trigger |
| `>` | which-key-trigger |
| `[` | which-key-trigger |
| `]` | which-key-trigger |
| ``` | which-key-trigger marks |
| `g` | which-key-trigger |
| `g'` | which-key-trigger marks |
| `g`` | which-key-trigger marks |
| `z` | which-key-trigger |
| `z=` | which-key-trigger spelling |

### Paket & pemeliharaan

| Key | Action |
| --- | --- |
| `leader pD` | Distro update |
| `leader pM` | Mason update |
| `leader pT` | Treesitter update |
| `leader pU` | Lazy update |
| `leader pc` | Distro changelog |
| `leader pm` | Mason open |
| `leader pt` | Treesitter open |
| `leader pu` | Lazy open |
| `leader pv` | Distro version |

### Lainnya

| Key | Action |
| --- | --- |
| `leader Dd` | Open documentation |
| `leader Dm` | Markmap |
| `leader TT` | Output panel |
| `leader Ta` | All |
| `leader Tc` | Coverage |
| `leader Te` | E2e |
| `leader Tf` | File |
| `leader Ts` | Stop unit |
| `leader Tu` | Unit |
| `leader W` | Save as sudo |
| `leader h` | Home screen |
| `leader mm` | Open compiler |
| `leader mt` | compiler results |
| `leader n` | New file |
| `leader q` | Quit |
| `leader w` | Save |
| `&` | :help &-default |
| `<C-S>` | Force write |
| `<C-Y>` | Copy to cliboard |
| `<F6>` | Open compiler |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<S-Down>` | Fast move down |
| `<S-F7>` | compiler resume |
| `<S-Up>` | Fast move up |
| `Y` | :help Y-default |
| `[<C-L>` | :lpfile |
| `[<C-Q>` | :cpfile |
| `[<C-T>` | :ptprevious |
| `[A` | :rewind |
| `[B` | :brewind |
| `[L` | :lrewind |
| `[Q` | :crewind |
| `[T` | :trewind |
| `[a` | :previous |
| `[b` | :bprevious |
| `[l` | :lprevious |
| `[q` | :cprevious |
| `]<C-L>` | :lnfile |
| `]<C-Q>` | :cnfile |
| `]<C-T>` | :ptnext |
| `]A` | :last |
| `]B` | :blast |
| `]L` | :llast |
| `]Q` | :clast |
| `]T` | :tlast |
| `]a` | :next |
| `]b` | :bnext |
| `]l` | :lnext |
| `]q` | :cnext |
| `gJ` | Call tree (outgoing) |
| `gj` | Call tree (incoming) |

## Insert mode (`i`)

14 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `<C-S>` | vim.lsp.buf.signature_help() |

### Buffer, tab & sesi

| Key | Action |
| --- | --- |
| `<S-Tab>` | vim.snippet.jump if active, otherwise <S-Tab> |
| `<Tab>` | vim.snippet.jump if active, otherwise <Tab> |

### Jendela & split

| Key | Action |
| --- | --- |
| `<C-W>` | :help i_CTRL-W-default |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `<Plug>luasnip-delete-check` | LuaSnip: Removes current snippet from jumplist |
| `<Plug>luasnip-expand-or-jump` | LuaSnip: Expand or jump in the current snippet |
| `<Plug>luasnip-jump-next` | LuaSnip: Jump to the next node |
| `<Plug>luasnip-jump-prev` | LuaSnip: Jump to the previous node |
| `<Plug>luasnip-next-choice` | LuaSnip: Change to the next choice from the choiceNode |
| `<Plug>luasnip-prev-choice` | LuaSnip: Change to the previous choice from the choiceNode |

### Editing & text object

| Key | Action |
| --- | --- |
| `<C-BS>` | Enable CTRL+backsace to delete. |

### Lainnya

| Key | Action |
| --- | --- |
| `<C-U>` | :help i_CTRL-U-default |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<Plug>luasnip-expand-snippet` | LuaSnip: Expand the current snippet |

## Visual + Select (gabungan x dan s) (`v`)

46 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `leader la` | LSP code action |
| `leader lf` | Format buffer |
| `<C-S>` | vim.lsp.buf.signature_help() |
| `gra` | vim.lsp.buf.code_action() |

### Debug, terminal & task

| Key | Action |
| --- | --- |
| `leader dE` | Evaluate Input |

### File explorer & markdown

| Key | Action |
| --- | --- |
| `gx` | Opens filepath or URI under cursor with the system handler (file explorer, web browser, …) |

### Buffer, tab & sesi

| Key | Action |
| --- | --- |
| `<S-Tab>` | vim.snippet.jump if active, otherwise <S-Tab> |
| `<Tab>` | vim.snippet.jump if active, otherwise <Tab> |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `<C-M>` | Hop to word |
| `<Plug>luasnip-expand-or-jump` | LuaSnip: Expand or jump in the current snippet |
| `<Plug>luasnip-jump-next` | LuaSnip: Jump to the next node |
| `<Plug>luasnip-jump-prev` | LuaSnip: Jump to the previous node |
| `<Plug>luasnip-next-choice` | LuaSnip: Change to the next choice from the choiceNode |
| `<Plug>luasnip-prev-choice` | LuaSnip: Change to the previous choice from the choiceNode |
| `G` | G and go to the last position (visual) |
| `[N` | Select previous sibling node |
| `[i` | Go to indent scope top |
| `[n` | Select previous node |
| `]N` | Select next sibling node |
| `]i` | Go to indent scope bottom |
| `]n` | Select next node |
| `gg` | gg and go to the first position (visual) |

### Editing & text object

| Key | Action |
| --- | --- |
| `leader /` | Toggle comment |
| `<C-D>` | Copy to clipboard and delete line |
| `<S-Tab>` | unindent line |
| `<Tab>` | indent line |
| `<lt>` | unindent line |
| `>` | indent line |
| `C` | Change without yanking |
| `P` | Yank what you are going to override, then paste |
| `X` | Delete all characters in line |
| `an` | Select parent (outer) node |
| `c` | Change without yanking |
| `gc` | Toggle comment |
| `in` | Select child (inner) node |
| `p` | Paste content you've previourly yanked |
| `x` | Delete all characters in line |

### Lainnya

| Key | Action |
| --- | --- |
| `#` | :help v_#-default |
| `*` | :help v_star-default |
| `<C-Y>` | Copy to cliboard |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<Plug>luasnip-expand-snippet` | LuaSnip: Expand the current snippet |
| `@` | :help v_@-default |
| `Q` | :help v_Q-default |
| `ai` | Object scope with border |
| `ii` | Object scope |

## Visual mode (`x`)

37 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `leader la` | LSP code action |
| `leader lf` | Format buffer |
| `gra` | vim.lsp.buf.code_action() |

### Debug, terminal & task

| Key | Action |
| --- | --- |
| `leader dE` | Evaluate Input |

### File explorer & markdown

| Key | Action |
| --- | --- |
| `gx` | Opens filepath or URI under cursor with the system handler (file explorer, web browser, …) |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `<C-M>` | Hop to word |
| `G` | G and go to the last position (visual) |
| `[N` | Select previous sibling node |
| `[i` | Go to indent scope top |
| `[n` | Select previous node |
| `]N` | Select next sibling node |
| `]i` | Go to indent scope bottom |
| `]n` | Select next node |
| `gg` | gg and go to the first position (visual) |

### Editing & text object

| Key | Action |
| --- | --- |
| `leader /` | Toggle comment |
| `<C-D>` | Copy to clipboard and delete line |
| `<S-Tab>` | unindent line |
| `<Tab>` | indent line |
| `<lt>` | unindent line |
| `>` | indent line |
| `C` | Change without yanking |
| `P` | Yank what you are going to override, then paste |
| `X` | Delete all characters in line |
| `an` | Select parent (outer) node |
| `c` | Change without yanking |
| `gc` | Toggle comment |
| `in` | Select child (inner) node |
| `p` | Paste content you've previourly yanked |
| `x` | Delete all characters in line |

### Lainnya

| Key | Action |
| --- | --- |
| `#` | :help v_#-default |
| `*` | :help v_star-default |
| `<C-Y>` | Copy to cliboard |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `@` | :help v_@-default |
| `Q` | :help v_Q-default |
| `ai` | Object scope with border |
| `ii` | Object scope |

## Select mode (`s`)

12 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `leader la` | LSP code action |
| `leader lf` | Format buffer |
| `<C-S>` | vim.lsp.buf.signature_help() |

### Buffer, tab & sesi

| Key | Action |
| --- | --- |
| `<S-Tab>` | vim.snippet.jump if active, otherwise <S-Tab> |
| `<Tab>` | vim.snippet.jump if active, otherwise <Tab> |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `<Plug>luasnip-expand-or-jump` | LuaSnip: Expand or jump in the current snippet |
| `<Plug>luasnip-jump-next` | LuaSnip: Jump to the next node |
| `<Plug>luasnip-jump-prev` | LuaSnip: Jump to the previous node |
| `<Plug>luasnip-next-choice` | LuaSnip: Change to the next choice from the choiceNode |
| `<Plug>luasnip-prev-choice` | LuaSnip: Change to the previous choice from the choiceNode |

### Lainnya

| Key | Action |
| --- | --- |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<Plug>luasnip-expand-snippet` | LuaSnip: Expand the current snippet |

## Operator-pending mode (`o`)

8 mapping.

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `[i` | Go to indent scope top |
| `]i` | Go to indent scope bottom |

### Editing & text object

| Key | Action |
| --- | --- |
| `an` | Select parent (outer) node |
| `gc` | Comment textobject |
| `in` | Select child (inner) node |

### Lainnya

| Key | Action |
| --- | --- |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `ai` | Object scope with border |
| `ii` | Object scope |

## Command-line mode (`c`)

6 mapping.

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `<Plug>luasnip-delete-check` | LuaSnip: Removes current snippet from jumplist |

### Lainnya

| Key | Action |
| --- | --- |
| `<Down>` | Wildmenu fix for neovim bug #9953 |
| `<Left>` | Wildmenu fix for neovim bug #9953 |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<Right>` | Wildmenu fix for neovim bug #9953 |
| `<Up>` | Wildmenu fix for neovim bug #9953 |

## Terminal mode (`t`)

6 mapping.

### Debug, terminal & task

| Key | Action |
| --- | --- |
| `<C-'>` | terminal |
| `<C-H>` | Terminal left window navigation |
| `<C-J>` | Terminal down window navigation |
| `<C-K>` | Terminal up window navigation |
| `<C-L>` | Terminal right window navigation |
| `<F7>` | terminal |

## Insert + Command-line (map!) (`!`)

18 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `<C-S>` | vim.lsp.buf.signature_help() |

### Buffer, tab & sesi

| Key | Action |
| --- | --- |
| `<S-Tab>` | vim.snippet.jump if active, otherwise <S-Tab> |
| `<Tab>` | vim.snippet.jump if active, otherwise <Tab> |

### Jendela & split

| Key | Action |
| --- | --- |
| `<C-W>` | :help i_CTRL-W-default |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `<Plug>luasnip-delete-check` | LuaSnip: Removes current snippet from jumplist |
| `<Plug>luasnip-expand-or-jump` | LuaSnip: Expand or jump in the current snippet |
| `<Plug>luasnip-jump-next` | LuaSnip: Jump to the next node |
| `<Plug>luasnip-jump-prev` | LuaSnip: Jump to the previous node |
| `<Plug>luasnip-next-choice` | LuaSnip: Change to the next choice from the choiceNode |
| `<Plug>luasnip-prev-choice` | LuaSnip: Change to the previous choice from the choiceNode |

### Editing & text object

| Key | Action |
| --- | --- |
| `<C-BS>` | Enable CTRL+backsace to delete. |

### Lainnya

| Key | Action |
| --- | --- |
| `<C-U>` | :help i_CTRL-U-default |
| `<Down>` | Wildmenu fix for neovim bug #9953 |
| `<Left>` | Wildmenu fix for neovim bug #9953 |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<Plug>luasnip-expand-snippet` | LuaSnip: Expand the current snippet |
| `<Right>` | Wildmenu fix for neovim bug #9953 |
| `<Up>` | Wildmenu fix for neovim bug #9953 |

## Agregat semua mode (duplikat dari mode lain) (`a`)

326 mapping.

### LSP & diagnostik

| Key | Action |
| --- | --- |
| `leader lD` | Diagnostics |
| `leader lH` | Signature help |
| `leader lI` | None-ls information |
| `leader lL` | LSP restart |
| `leader lR` | Hover references |
| `leader lS` | Search symbol in workspace |
| `leader la` | LSP code action |
| `leader ld` | Hover diagnostics |
| `leader lf` | Format buffer |
| `leader lh` | Hover help |
| `leader li` | LSP information |
| `leader ll` | LSP codelens run |
| `leader lm` | Hover man |
| `leader lr` | Rename current symbol |
| `leader ls` | Search symbol in buffer |
| `leader ud` | LSP Diagnostics [g] |
| `<C-S>` | vim.lsp.buf.signature_help() |
| `K` | vim.lsp.buf.hover() |
| `[D` | Jump to the first diagnostic in the current buffer |
| `[d` | Jump to the previous diagnostic in the current buffer |
| `[d` | Previous diagnostic |
| `]D` | Jump to the last diagnostic in the current buffer |
| `]d` | Jump to the next diagnostic in the current buffer |
| `]d` | Next diagnostic |
| `gD` | Goto declaration of current symbol |
| `gH` | Signature help |
| `gI` | Goto implementation of current symbol |
| `gO` | vim.lsp.buf.document_symbol() |
| `gS` | Search symbol in workspace |
| `gT` | Goto definition of current type |
| `gd` | Goto definition of current symbol |
| `gh` | Hover help |
| `gl` | Hover diagnostics |
| `gm` | Hover man |
| `gr` | References of current symbol |
| `gra` | vim.lsp.buf.code_action() |
| `gri` | vim.lsp.buf.implementation() |
| `grn` | vim.lsp.buf.rename() |
| `grr` | vim.lsp.buf.references() |
| `grt` | vim.lsp.buf.type_definition() |
| `grx` | vim.lsp.codelens.run() |
| `gs` | Search symbol in buffer |

### Git

| Key | Action |
| --- | --- |
| `leader gC` | Git commits (current file) |
| `leader gL` | View full Git blame |
| `leader gP` | Open in github  |
| `leader gS` | Stage Git buffer |
| `leader gb` | Git branches |
| `leader gc` | Git commits (repository) |
| `leader gd` | View Git diff |
| `leader gh` | Reset Git hunk |
| `leader gl` | View Git blame |
| `leader gp` | Preview Git hunk |
| `leader gr` | Reset Git buffer |
| `leader gs` | Stage Git hunk |
| `leader gt` | Git status |
| `leader gu` | Unstage Git hunk |
| `[g` | Previous Git hunk |
| `]g` | Next Git hunk |

### Debug, terminal & task

| Key | Action |
| --- | --- |
| `leader Td` | Unit in debugger |
| `leader Tt` | Neotest summary |
| `leader dB` | Clear Breakpoints |
| `leader dC` | Conditional Breakpoint (S-F9) |
| `leader dE` | Evaluate Input |
| `leader dO` | Step Out (S-F11) |
| `leader dQ` | Terminate Session (S-F5) |
| `leader dR` | REPL |
| `leader db` | Step Into (F11) |
| `leader dc` | Start/Continue (F5) |
| `leader dh` | Debugger Hover |
| `leader do` | Step Back (S-F10) |
| `leader dp` | Pause |
| `leader dq` | Close Session |
| `leader dr` | Restart (C-F5) |
| `leader ds` | Run To Cursor |
| `leader du` | Debugger UI |
| `leader th` | Toggleterm horizontal split |
| `leader tt` | ToggleTerm float |
| `leader tv` | Toggleterm vertical split |
| `<C-'>` | terminal |
| `<C-F5>` | Debugger: Restart |
| `<F10>` | Debugger: Step Over |
| `<F11>` | Debugger: Step Into |
| `<F5>` | Debugger: Start |
| `<F7>` | terminal |
| `<F9>` | Debugger: Toggle Breakpoint |
| `<S-F10>` | Debugger: Step Back |
| `<S-F11>` | Debugger: Step Out |
| `<S-F5>` | Debugger: Stop |
| `<S-F9>` | Debugger: Conditional Breakpoint |

### AI & asisten

| Key | Action |
| --- | --- |
| `leader a` | Ask chatgpt |

### File explorer & markdown

| Key | Action |
| --- | --- |
| `leader Dp` | Markdown preview |
| `leader e` | Neotree |
| `leader i` | Aerial |
| `leader r` | File browser |
| `gx` | Opens filepath or URI under cursor with the system handler (file explorer, web browser, …) |

### Pencarian & file

| Key | Action |
| --- | --- |
| `leader Sf` | Search sessions |
| `leader f'` | Find marks |
| `leader f/` | Find words in current buffer |
| `leader f<CR>` | Resume previous search |
| `leader fB` | Find buffers |
| `leader fC` | Find commands |
| `leader fF` | Find files (no hidden) |
| `leader fH` | Find files in Home |
| `leader fW` | Find words in project (no hidden) |
| `leader fa` | Find nvim config files |
| `leader fb` | Find and replace word in buffer |
| `leader fc` | Find word under cursor in project |
| `leader ff` | Find all files |
| `leader fh` | Find help |
| `leader fk` | Find keymaps |
| `leader fm` | Find man |
| `leader fn` | Find notifications |
| `leader fo` | Find recent |
| `leader fp` | Find project |
| `leader fq` | Find macro history |
| `leader fr` | Find and replace word in project |
| `leader fs` | Find snippets |
| `leader ft` | Find themes |
| `leader fu` | Find in undo tree |
| `leader fv` | Find vim registers |
| `leader fw` | Find words in project |
| `leader fy` | Find yank history |
| `gx` | Open the file under cursor with a program |

### Buffer, tab & sesi

| Key | Action |
| --- | --- |
| `leader C` | Close buffer |
| `leader S.` | Load current directory session |
| `leader Sd` | Delete session |
| `leader Sl` | Load last session |
| `leader Ss` | Save this session |
| `leader bC` | Close all buffers |
| `leader b\` | Horizontal split buffer from tabline |
| `leader ba` | Write all changed buffers |
| `leader bb` | Select buffer from tabline |
| `leader bc` | Close all buffers except current |
| `leader bd` | Delete buffer from tabline |
| `leader bl` | Close all buffers to the left |
| `leader br` | Close all buffers to the right |
| `leader bse` | Sort by extension (buffers) |
| `leader bsi` | Sort by buffer number (buffers) |
| `leader bsm` | Sort by modification (buffers) |
| `leader bsp` | Sort by full path (buffers) |
| `leader bsr` | Sort by relative path (buffers) |
| `leader bw` | Close window |
| `leader b\|` | Vertical split buffer from tabline |
| `leader c` | Wipe buffer |
| `<S-PageDown>` | Page down exactly a 20% of the total size of the buffer |
| `<S-PageUp>` | Page up exactly 20% of the total size of the buffer |
| `<S-Tab>` | vim.snippet.jump if active, otherwise <S-Tab> |
| `<Tab>` | FIX: Prevent TAB from behaving like <C-i>, as they share the same internal code |
| `<Tab>` | vim.snippet.jump if active, otherwise <Tab> |
| `<lt>b` | Move buffer tab left |
| `>b` | Move buffer tab right |
| `[[` | Previous buffer |
| `[t` | Previous tab |
| `]]` | Next buffer |
| `]t` | Next tab |

### Jendela & split

| Key | Action |
| --- | --- |
| `<C-Down>` | Resize split down |
| `<C-H>` | Move to left split |
| `<C-J>` | Move to below split |
| `<C-K>` | Move to above split |
| `<C-L>` | Move to right split |
| `<C-Left>` | Resize split left |
| `<C-Right>` | Resize split right |
| `<C-Up>` | Resize split up |
| `<C-W>` | which-key-trigger |
| `<C-W><C-D>` | Show diagnostics under the cursor |
| `<C-W>d` | Show diagnostics under the cursor |
| `\` | Horizontal Split |
| `\|` | Vertical Split |

### Navigasi & gerakan

| Key | Action |
| --- | --- |
| `0` | Go to the fist character of the line (aliases 0 to ^) |
| `<C-M>` | Hop to word |
| `<Plug>luasnip-delete-check` | LuaSnip: Removes current snippet from jumplist |
| `<Plug>luasnip-expand-or-jump` | LuaSnip: Expand or jump in the current snippet |
| `<Plug>luasnip-jump-next` | LuaSnip: Jump to the next node |
| `<Plug>luasnip-jump-prev` | LuaSnip: Jump to the previous node |
| `<Plug>luasnip-next-choice` | LuaSnip: Change to the next choice from the choiceNode |
| `<Plug>luasnip-prev-choice` | LuaSnip: Change to the previous choice from the choiceNode |
| `G` | G and go to the last position |
| `G` | G and go to the last position (visual) |
| `[N` | Select previous sibling node |
| `[i` | Go to indent scope top |
| `[n` | Select previous node |
| `]N` | Select next sibling node |
| `]i` | Go to indent scope bottom |
| `]n` | Select next node |
| `gg` | gg and go to the first position |
| `gg` | gg and go to the first position (visual) |
| `j` | Move cursor down |
| `k` | Move cursor up |

### Editing & text object

| Key | Action |
| --- | --- |
| `leader /` | Toggle comment |
| `leader /` | Toggle comment line |
| `leader mr` | Compiler redo |
| `"` | which-key-trigger registers |
| `<C-A>` | Visually select all |
| `<C-D>` | Copy to clipboard and delete line |
| `<C-P>` | Paste from clipboard |
| `<S-F6>` | Compiler redo |
| `<S-Tab>` | unindent line |
| `<Tab>` | indent line |
| `<lt>` | unindent line |
| `>` | indent line |
| `C` | Change without yanking |
| `P` | Yank what you are going to override, then paste |
| `X` | Delete all characters in line |
| `X` | Delete before character without yanking it |
| `[` |  Add empty line above cursor |
| `]` |  Add empty line below cursor |
| `an` | Select parent (outer) node |
| `c` | Change without yanking |
| `gc` | Comment textobject |
| `gc` | Toggle comment |
| `gcc` | Toggle comment line |
| `in` | Select child (inner) node |
| `p` | Paste content you've previourly yanked |
| `x` | Delete all characters in line |
| `x` | Delete character without yanking it |
| `zM` | Close all folds |
| `zN` | Fold region |
| `zR` | Open all folds |
| `zm` | Fold more |
| `zn` | Fold comments |
| `zp` | Peek fold |
| `zr` | Fold less |

### UI & toggle

| Key | Action |
| --- | --- |
| `leader ` | which-key-trigger |
| `leader TC` | Coverage signs (toggle) |
| `leader uA` | Animations [g] |
| `leader uC` | CSS #colors [g] |
| `leader uF` | Autoformat [g] |
| `leader uH` | LSP inlay hints [b] |
| `leader uL` | Codelens [b] |
| `leader uN` | Notifications [g] |
| `leader uP` | Paste mode [g] |
| `leader uS` | Conceal [w] |
| `leader uT` | Tabulation [b] |
| `leader ua` | Autopairs [g] |
| `leader ub` | Background [g] |
| `leader uc` | Autocompletion [g] |
| `leader uf` | Autoformat [b] |
| `leader ug` | Signcolumn [w] |
| `leader uh` | Foldcolumn [w] |
| `leader ul` | Statusline [*] |
| `leader un` | Line numbers [w] |
| `leader up` | LSP signature [g] |
| `leader us` | Spellcheck [w] |
| `leader ut` | Tabline [g] |
| `leader uu` | URL highlight [g] |
| `leader uw` | Line wrap [w] |
| `leader uy` | Syntax highlight [b] |
| `leader uz` | Zen mode [g] |
| `'` | which-key-trigger marks |
| `<lt>` | which-key-trigger |
| `>` | which-key-trigger |
| `[` | which-key-trigger |
| `]` | which-key-trigger |
| ``` | which-key-trigger marks |
| `g` | which-key-trigger |
| `g'` | which-key-trigger marks |
| `g`` | which-key-trigger marks |
| `z` | which-key-trigger |
| `z=` | which-key-trigger spelling |

### Paket & pemeliharaan

| Key | Action |
| --- | --- |
| `leader pD` | Distro update |
| `leader pM` | Mason update |
| `leader pT` | Treesitter update |
| `leader pU` | Lazy update |
| `leader pc` | Distro changelog |
| `leader pm` | Mason open |
| `leader pt` | Treesitter open |
| `leader pu` | Lazy open |
| `leader pv` | Distro version |

### Lainnya

| Key | Action |
| --- | --- |
| `leader Dd` | Open documentation |
| `leader Dm` | Markmap |
| `leader TT` | Output panel |
| `leader Ta` | All |
| `leader Tc` | Coverage |
| `leader Te` | E2e |
| `leader Tf` | File |
| `leader Ts` | Stop unit |
| `leader Tu` | Unit |
| `leader W` | Save as sudo |
| `leader h` | Home screen |
| `leader mm` | Open compiler |
| `leader mt` | compiler results |
| `leader n` | New file |
| `leader q` | Quit |
| `leader w` | Save |
| `#` | :help v_#-default |
| `&` | :help &-default |
| `*` | :help v_star-default |
| `<C-S>` | Force write |
| `<C-Y>` | Copy to cliboard |
| `<F6>` | Open compiler |
| `<Plug>luasnip-expand-repeat` | LuaSnip: Repeat last node expansion |
| `<Plug>luasnip-expand-snippet` | LuaSnip: Expand the current snippet |
| `<S-Down>` | Fast move down |
| `<S-F7>` | compiler resume |
| `<S-Up>` | Fast move up |
| `@` | :help v_@-default |
| `Q` | :help v_Q-default |
| `Y` | :help Y-default |
| `[<C-L>` | :lpfile |
| `[<C-Q>` | :cpfile |
| `[<C-T>` | :ptprevious |
| `[A` | :rewind |
| `[B` | :brewind |
| `[L` | :lrewind |
| `[Q` | :crewind |
| `[T` | :trewind |
| `[a` | :previous |
| `[b` | :bprevious |
| `[l` | :lprevious |
| `[q` | :cprevious |
| `]<C-L>` | :lnfile |
| `]<C-Q>` | :cnfile |
| `]<C-T>` | :ptnext |
| `]A` | :last |
| `]B` | :blast |
| `]L` | :llast |
| `]Q` | :clast |
| `]T` | :tlast |
| `]a` | :next |
| `]b` | :bnext |
| `]l` | :lnext |
| `]q` | :cnext |
| `ai` | Object scope with border |
| `gJ` | Call tree (outgoing) |
| `gj` | Call tree (incoming) |
| `ii` | Object scope |

