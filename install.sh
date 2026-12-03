#!/bin/bash

set -o errexit
set -o pipefail

printf " Enter the directory to install dotfiles (default: $HOME/.dotfiles): "
read -r USER_INPUT
DOTFILES_DIR="${USER_INPUT:-$HOME/.dotfiles}"
REPO_URL="https://github.com/MuntasirSZN/dotfiles.git"

# Check if dotfiles directory exists
if [ -d "$DOTFILES_DIR" ]; then
	echo " Dotfiles already installed in $DOTFILES_DIR"
	printf " Do you want to reinstall? (y/n): "
	read -r REINSTALL
	if [ "$REINSTALL" = "y" ]; then
		echo " Removing existing dotfiles..."
		rm -rf "$DOTFILES_DIR"
	else
		echo " Exiting..."
		exit 0
	fi
fi

# Clone dotfiles repository if not already present
if [ ! -d "$DOTFILES_DIR/.git" ]; then
	echo " Cloning dotfiles repository..."
	git clone --recursive "$REPO_URL" "$DOTFILES_DIR"
fi

echo " Rebuilding NixOS with Hjem..."
sudo nixos-rebuild switch --flake "$DOTFILES_DIR/.config/nixos#nixos"
