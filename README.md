<h1 align="center">
  <img src="https://readme-typing-svg.herokuapp.com/?lines=👋+Welcome+To+My+Dotfiles!;&font=Poppins&center=true">
</h1>

<h4 align="center">
  <img src="https://img.shields.io/static/v1.svg?style=for-the-badge&label=License&message=MIT&logoColor=d9e0ee&colorA=363a4f&colorB=b7bdf8&logo=homepage&labelColor=1E1E2E" alt="License">
  <img src="https://img.shields.io/github/issues/MuntasirSZN/dotfiles?colorA=363a4f&colorB=f5a97f&style=for-the-badge&logo=github&labelColor=1E1E2E" alt="GitHub issues">
  <img src="https://img.shields.io/github/stars/MuntasirSZN/dotfiles?style=for-the-badge&logo=andela&color=FFB686&logoColor=D9E0EE&labelColor=1E1E2E" alt="GitHub stars">
  <img src="https://img.shields.io/github/last-commit/MuntasirSZN/dotfiles?&style=for-the-badge&color=FFB1C8&logoColor=D9E0EE&labelColor=1E1E2E&logo=git" alt="Last commit">
  <img alt="Repo size" src="https://img.shields.io/github/languages/code-size/MuntasirSZN/dotfiles?style=for-the-badge&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCA0NDggNTEyIj48IS0tIUZvbnQgQXdlc29tZSBGcmVlIDYuNy4yIGJ5IEBmb250YXdlc29tZSAtIGh0dHBzOi8vZm9udGF3ZXNvbWUuY29tIExpY2Vuc2UgLSBodHRwczovL2ZvbnRhd2Vzb21lLmNvbS9saWNlbnNlL2ZyZWUgQ29weXJpZ2h0IDIwMjUgRm9udGljb25zLCBJbmMuLS0%2BPHBhdGggc3Ryb2tlPSIjQ0JBNkY3IiBmaWxsPSIjQ0JBNkY3IiBkPSJNOTYgMEM0MyAwIDAgNDMgMCA5NkwwIDQxNmMwIDUzIDQzIDk2IDk2IDk2bDI4OCAwIDMyIDBjMTcuNyAwIDMyLTE0LjMgMzItMzJzLTE0LjMtMzItMzItMzJsMC02NGMxNy43IDAgMzItMTQuMyAzMi0zMmwwLTMyMGMwLTE3LjctMTQuMy0zMi0zMi0zMkwzODQgMCA5NiAwem0wIDM4NGwyNTYgMCAwIDY0TDk2IDQ0OGMtMTcuNyAwLTMyLTE0LjMtMzItMzJzMTQuMy0zMiAzMi0zMnptMzItMjQwYzAtOC44IDcuMi0xNiAxNi0xNmwxOTIgMGM4LjggMCAxNiA3LjIgMTYgMTZzLTcuMiAxNi0xNiAxNmwtMTkyIDBjLTguOCAwLTE2LTcuMi0xNi0xNnptMTYgNDhsMTkyIDBjOC44IDAgMTYgNy4yIDE2IDE2cy03LjIgMTYtMTYgMTZsLTE5MiAwYy04LjggMC0xNi03LjItMTYtMTZzNy4yLTE2IDE2LTE2eiIvPjwvc3ZnPg%3D%3D&logoColor=CBA6F7&labelColor=1e1e2e&color=B4BEFE">
</h4>

Personal dotfiles managed with [Hjem](https://github.com/feel-co/hjem) on NixOS. No GNU Stow.

## Layout

This repo mirrors `$HOME`; Hjem symlinks each entry into your home directory:

- `.config/` — application configs, one top-level directory per app (e.g. `.config/nvim`, `.config/hypr`). No per-app stow packages.
- `.config/nixos/` — NixOS + Hjem flake (`flake.nix`, `hjem.nix`, `home.nix`, ...).
- Home-level dotfiles at the repo root (`.bashrc`, `.bash_profile`, `.gitconfig`, `.gitmessage`, `.gitignore_global`, `.tmux.conf`, `.tmux/`, `.zen/`, ...).

`hjem.users.muntasir.files` in `.config/nixos/hjem.nix` lists what is linked; sources are the same relative path in this repo.

## Installation

### NixOS (recommended)

```sh
git clone --recursive https://github.com/MuntasirSZN/dotfiles.git ~/.dotfiles
sudo nixos-rebuild switch --flake ~/.dotfiles/.config/nixos#nixos
```

Or run the helper script (clones, then rebuilds):

```sh
curl -s https://raw.githubusercontent.com/MuntasirSZN/dotfiles/main/install.sh -o install.sh && chmod +x install.sh && ./install.sh
```

> [!Note]
> Check the script first before running it. Only NixOS is supported. If you have old `stow */` symlinks in `$HOME`, remove them first (e.g. `stow -D */` before pulling this layout), or set `hjem.clobberByDefault = true`, before rebuilding.

### Rebuild after changes

```sh
sudo nixos-rebuild switch --flake ~/.dotfiles/.config/nixos#nixos
```

## Contributing

Contributions are welcome! Feel free to fork this repository and submit pull requests.

## License

MIT — see [LICENSE](./LICENSE).
