# Workflow Keymaps

Contoh alur kerja memakai keymap yang benar-benar ada di konfigurasi ini.
`leader` = `Space`. Semua key di sini diambil dari dump keymap runtime.

## 1. Buka dan cari file

1. `leader ff` — semua file.
2. `leader fF` — file tanpa hidden.
3. `leader fo` — file yang baru dibuka.
4. `leader fW` atau `leader fw` — cari kata di project.
5. `leader fk` — cari keymap lain kalau lupa.
6. `leader fh` — cari help.

Di dalam picker: `Enter` buka, `<C-j>`/`<C-k>` pindah pilihan, `Esc` tutup.
`leader fp` untuk pindah project, `leader fH` untuk mulai dari Home.

## 2. Ganti nama dan replace

- `grn` — rename simbol lewat LSP (aman untuk seluruh referensi).
- `leader fb` — replace kata di buffer.
- `leader fr` — replace kata di project.
- `leader fc` — cari kata di bawah kursor di project.

## 3. Navigasi kode dengan LSP

1. `grr` — daftar references.
2. `gri` — implementation.
3. `grt` — type definition.
4. `gO` — daftar symbol di file.
5. `gra` — code action.
6. `grx` — jalankan code lens.
7. `leader lR` — hover references.
8. `leader lD` — daftar diagnostics.
9. `leader lf` di normal atau visual — format buffer/selection.
10. `gj` / `gJ` — call tree incoming / outgoing.

## 4. Loncat antar error

- `]d` / `[d` — diagnostic berikutnya / sebelumnya.
- `]D` / `[D` — diagnostic pertama / terakhir di buffer.
- `<C-W>d` atau `<C-W><C-D>` — lihat diagnostic di bawah kursor.
- `leader ud` — nyalakan/matikan tampilan diagnostic.

## 5. Git

1. `]g` / `[g` — hunk berikutnya / sebelumnya.
2. `leader gd` — diff file.
3. `leader gp` — preview hunk.
4. `leader gs` — stage hunk (atau `leader gS` stage seluruh buffer).
5. `leader gu` — unstage hunk.
6. `leader gh` / `leader gr` — reset hunk / buffer.
7. `leader gl` / `leader gL` — blame baris / full.
8. `leader gt` — status, `leader gb` branches, `leader gc` commits.
9. `leader gP` — buka file di GitHub.

## 6. Buffer dan tab

- `]]` / `[[` — buffer berikutnya / sebelumnya.
- `]t` / `[t` — tab berikutnya / sebelumnya.
- `leader bb` — pilih buffer dari tabline.
- `leader bd` — hapus buffer dari tabline.
- `leader bc` — tutup semua kecuali yang aktif.
- `leader bC` — tutup semua buffer.
- `leader bl` / `leader br` — tutup buffer di kiri / kanan.
- `leader b|` / `leader b\` — buka buffer di split vertikal / horizontal.
- `<lt>b` / `>b` — geser tab buffer ke kiri / kanan.
- `leader c` / `leader C` — wipe buffer / tutup buffer.

## 7. Jendela dan split

1. `|` — split vertikal.
2. `\` — split horizontal.
3. `<C-h>` `<C-j>` `<C-k>` `<C-l>` — pindah split.
4. `<C-Left>` `<C-Right>` `<C-Up>` `<C-Down>` — ubah ukuran split.

## 8. Komentar

- `gcc` di normal, `gc` di visual/operator-pending.
- `leader /` — toggle komentar (normal dan visual).

## 9. Terminal dan debug

- `<C-'>` atau `<F7>` — buka terminal.
- `leader tv` / `leader th` / `leader tt` — terminal vertikal / horizontal / float.
- `leader dc` — start/continue.
- `leader db` / `leader dO` / `leader do` — step into / out / back.
- `leader dr` / `leader dp` / `leader ds` / `leader du` — restart / pause / run to cursor / debugger UI.
- `leader dh` / `leader dE` / `leader dR` — hover / evaluate input / REPL.
- `leader dB` / `leader dC` — breakpoint / conditional breakpoint.
- `leader dq` / `leader dQ` — tutup / terminate session.

## 10. File explorer

- `leader e` — NeoTree (toggle).
- `leader r` — Yazi file browser.

Di dalam NeoTree: `[[` / `]]` pindah source sebelumnya / berikutnya.

## 11. Session

- `leader Ss` — simpan session.
- `leader Sl` — load session terakhir.
- `leader S.` — load session direktori ini.
- `leader Sf` — cari session.
- `leader Sd` — hapus session.

## 12. UI dan kenyamanan

- `leader uz` — zen mode.
- `leader un` / `leader uw` / `leader us` / `leader ug` / `leader uh` / `leader ut` / `leader ul` / `leader uy` / `leader uc` / `leader up` / `leader ud` / `leader ua` / `leader ub` / `leader uS` / `leader uu` / `leader uP` / `leader uT` / `leader uA` / `leader uC` / `leader uN` — toggle angka baris, wrap, spell, signcolumn, foldcolumn, tabline, statusline, syntax, autocompletion, signature, diagnostics, autopairs, background, conceal, URL highlight, paste mode, tabulation, animations, warna CSS, notifications.
- `<C-W>` atau `<lt>` — buka which-key.

## 13. Copy, paste, register, undo

- `<C-Y>` copy ke clipboard, `<C-P>` paste dari clipboard, `<C-D>` copy lalu hapus baris.
- `leader fy` — riwayat yank; `leader fv` — register; `leader fu` — undo tree; `leader fq` — riwayat macro; `leader f'` — marks.
- `<C-A>` — pilih semua (visual select all).

## 14. Gerak cepat

- `<S-Up>` / `<S-Down>` — naik/turun cepat.
- `<S-PageUp>` / `<S-PageDown>` — halaman 20%.
- `<C-M>` — Hop ke kata.
- `<Tab>` / `<S-Tab>` di insert/select — jump snippet jika aktif.

## 15. Markdown

- `leader Dp` — preview markdown.

## 16. AI

- `leader a` — buka prompt Neural (fresh context: cwd, file, filetype, isi buffer).
- Di window Neural: tulis prompt lalu `<C-CR>` untuk kirim seluruh isi buffer.
- Ghost text completion muncul otomatis saat mengetik.

---

Catatan:

- Mode `a` adalah gabungan semua mode, jadi satu key bisa tampil beberapa kali di `keymaps.md`.
- Mapping LSP (mis. `leader lf`, `leader lR`, `leader lD`) baru terdaftar saat LSP attach ke buffer.
- Dump dibuat dengan file Go yang LSP-nya aktif, jadi mapping buffer-local ikut tercatat.
