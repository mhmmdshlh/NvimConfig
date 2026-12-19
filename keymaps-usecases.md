# Contoh Penggunaan Keymaps Sehari-hari

Kumpulan alur kerja nyata saat ngoding, menggabungkan key bawaan Neovim dengan keymap dari konfigurasi ini.

- `leader` = `Space`.
- `{n}` = angka, `{reg}` = register (`a`-`z`).
- Sebagian key adalah bawaan Neovim, sebagian dari config ini. Daftar lengkap ada di [keymaps.md](keymaps.md).
- Config ini tidak punya plugin multi-cursor, jadi "tambah kursor" diganti dengan teknik di bawah.

## 1. Mengedit banyak tempat sekaligus (pengganti multi-cursor)

Paling cepat, pakai `cgn` + `.`:

1. Taruh kursor di kata.
2. `*` cari kemunculan berikutnya.
3. `cgn` ganti kemunculan itu, ketik pengganti, `<Esc>`.
4. `.` untuk kemunculan berikutnya, `n` untuk melewati yang tidak ingin diubah.

Variasi:
- `gn` → `c` → pengganti → `.` (tanpa lompat dulu).
- `<C-v>` pilih kolom → `I` tulis → `<Esc>` (sisip di awal semua baris) atau `A` (akhir baris).
- `<C-v>` → `r{x}` ganti karakter, `c` ganti blok, `>` indent blok.
- `:%s/\<<C-r><C-w>\>/baru/g` ganti kata di bawah kursor (kata utuh).
- `:%s/foo/bar/gc` konfirmasi tiap kemunculan dengan `y`/`n`.
- `<leader>fb` ganti kata di buffer, `<leader>fr` ganti kata di project (Telescope).
- `gU`/`gu` di visual untuk ubah case banyak baris.

## 2. Memilih kata saat ini

- `viw` pilih kata, `vaw` kata + spasi, `v2iw` dua kata.
- `yiw` yank, `ciw` ganti, `diw` hapus, `g~iw` toggle case.
- `*` cari kata di bawah kursor ke depan, `#` ke belakang.
- `g*` cari tanpa batas kata (di buffer markdown `g*` dipakai checkmate, jadi konflik).

## 3. Makro: q dan Q

- `qa` mulai rekam ke register `a`, `q` berhenti, `@a` jalankan, `@@` ulangi.
- `5@a` jalankan lima kali, `qA` tambah isi makro `a`.
- `Q` di Neovim mengulang register terakhir (bukan mode Ex seperti Vim).
- Terapkan ke banyak baris:
  - `<C-v>` pilih baris → `:'<,'>normal @a`
  - `:g/^func/normal @a` jalankan pada tiap baris yang cocok.
- Edit makro: `"ap` tempel isi register, edit, lalu `"ay$` simpan kembali (pakai `0` dulu jika perlu dari awal baris).
- `<leader>fq` cari macro history.

## 4. r, R, dan case

- `r{x}` ganti satu karakter, `3rx` tiga karakter, `r<CR>` pecah baris.
- `R` replace mode (menimpa), `gR` virtual replace (tab tidak merusak teks).
- `~` toggle case satu karakter; `g~iw`, `gUiw`, `guiw`, `gUU`, `guu`.
- `J` gabung baris dengan spasi, `gJ` gabung tanpa spasi.

## 5. Repeat, undo, redo

- `.` ulangi perubahan terakhir.
- `u` undo, `<C-r>` redo, `U` undo satu baris.
- `g-` / `g+` mundur/maju di undo tree (di markdown `g-` dipakai checkmate).
- `<leader>fu` buka Telescope undo tree.
- `&` ulangi `:s` terakhir.

## 6. Kombinasi operator + text object

- `ciw` ganti kata, `caw` ganti kata + spasi.
- `ci(`, `ci{`, `ci"`, `ci'` ganti isi bracket/quote.
- `da{`, `di(`, `yi"`, `va{` hapus/yank/pilih.
- `>i{` indent isi block, `=a}` reindent.
- `gqip` rapikan paragraf, `gqap`.
- `gcc` komentar baris; `gc` + gerakan; di visual `gc`.
- `gv` pilih ulang seleksi terakhir.
- `g;` / `g,` lompat di change list.

## 7. Register & clipboard

Config memakai `clipboard=unnamedplus`, jadi `y`/`p` sudah lewat clipboard sistem.

- `"+y` / `"+p` eksplisit.
- `<C-Y>` copy ke clipboard, `<C-P>` paste dari clipboard, `<C-D>` copy baris lalu hapus.
- `"ayy` simpan baris ke register `a`, `"ap` tempel.
- `"0p` yank terakhir, `"1p` delete terakhir, `"_d` buang tanpa menyimpan.
- `<leader>fv` daftar register, `<leader>fy` yank history, `<leader>uP` paste mode (cegah autoindent).

## 8. LSP

- `gd` definition, `gD` declaration, `gI` implementation, `gT` type.
- `gr` references, `gH` signature, `gh` hover, `gl` hover diagnostics, `gm` man.
- `]d` / `[d` diagnostic berikut/sebelumnya; `<leader>lD` Telescope diagnostics; `<leader>ld` float diagnostics.
- `<leader>la` code action, `<leader>lr` rename, `<leader>lf` format, `<leader>ll` codelens, `<leader>lS` symbol workspace, `<leader>ls` symbol buffer, `<leader>lL` restart, `<leader>li` info.
- Alur: `gd` → edit → `]d` → `<leader>la` → `<leader>lf`.

## 9. Buffer, tab, dan window

- `]]` / `[[` buffer berikut/sebelumnya, `]t` / `[t` tab berikut/sebelumnya.
- `<leader>bb` pilih buffer, `<leader>bd` hapus, `<leader>bc` tutup semua kecuali ini, `<leader>bl` / `<leader>br` tutup kiri/kanan, `<leader>bw` tutup window, `<leader>ba` simpan semua.
- `|` split vertikal, `\` split horizontal, `<C-h/j/k/l>` pindah split, `<C-w>` menu window.
- `<leader>C` close buffer, `<leader>c` wipe buffer.

## 10. Cari file dan teks

- `<leader>ff` semua file, `fF` tanpa hidden, `fo` recent, `fp` project, `fB` buffer, `fk` keymaps, `fh` help, `ft` themes, `fs` snippets, `fa` config nvim, `fC` commands, `fm` man, `fn` notifications.
- `f/` kata di buffer, `fw` kata di project, `fW` tanpa hidden, `fc` kata di bawah kursor.
- `fr` ganti kata di project, `fb` ganti kata di buffer.
- `f'` marks, `fu` undo tree, `fv` registers, `fy` yank history, `fq` macro history.
- `/` cari, `?` cari mundur, `n` / `N` berikut/sebelumnya.
- `<C-M>` Hop to word.

## 11. Git

- `]g` / `[g` hunk berikut/sebelumnya.
- `<leader>gs` stage hunk, `gu` unstage hunk, `gh` reset hunk, `gp` preview hunk.
- `<leader>gl` blame, `gL` full blame, `gd` diff, `gt` status, `gS` stage buffer, `gr` reset buffer.
- `<leader>gb` branches, `gc` / `gC` commits repo/file, `gP` buka di GitHub.

## 12. Terminal dan debug

- `<leader>tt` float, `<leader>th` horizontal, `<leader>tv` vertical.
- Keluar dari terminal mode: `<C-\><C-n>`.
- Debug: `dc` start/continue, `db` step into, `do` step back, `dO` step out, `dr` restart, `dp` pause, `dq` close, `dQ` terminate, `du` UI, `dB` clear breakpoints, `dC` conditional breakpoint, `dE` evaluate, `dR` REPL, `ds` run to cursor, `dh` hover.

## 13. Toggle UI

- `uz` zen, `uw` wrap, `un` line numbers, `ud` diagnostics, `us` spell, `uF` autoformat global, `uf` autoformat buffer, `uy` syntax, `uP` paste mode, `uT` tabulation, `up` signature, `uH` inlay hints, `uL` codelens, `ut` tabline, `ul` statusline, `ug` / `uh` sign/fold column, `ub` background, `ua` autopairs, `uc` autocompletion, `uN` notifications.

## 14. Lain-lain yang sering dipakai

- `<C-a>` = select all di config ini. Untuk increment angka pakai `g<C-a>`, decrement `<C-x>` atau `g<C-x>`.
- `gi` kembali ke posisi insert terakhir.
- `<C-o>` / `<C-i>` lompat mundur/maju di jumplist.
- `m{a}` set mark, `'{a}` lompat, `:marks`, `<leader>f'`.
- `%` lompat ke bracket pasangannya.
- `zz` / `zt` / `zb` posisi layar.
- `za` / `zo` / `zc` / `zR` / `zM` fold; config menambah `zN` fold region, `zn` fold comments, `zp` peek, `zm` / `zr` fold lebih/sedikit.
- `xp` tukar karakter, `ddp` tukar baris.
- `@:` ulangi ex command terakhir.
- `ZZ` simpan & keluar, `ZQ` keluar tanpa simpan.
- `gf` buka file di bawah kursor, `gx` buka dengan program sistem, `<C-]>` lompat tag.
- `ga` tampilkan kode karakter.
- `C` = change tanpa yank (config), `S` / `cc`, `D`, `Y`.
- `q:` command window bawaan.

## 15. Markdown

- `g-` toggle check, `g*` buat check baru (checkmate, hanya di buffer markdown).

---

Ini contoh yang paling sering dipakai, bukan daftar lengkap. Kalau butuh key tertentu, cari di [keymaps.md](keymaps.md) atau tekan `leader` untuk which-key.
