#!/bin/sh

set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

echo "Checking dependencies..."

for cmd in git stow zsh; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Error: required command not found: $cmd" >&2
        exit 1
    fi
done

if [ "$(id -u)" -eq 0 ]; then
    echo "Error: do not run this script as root." >&2
    exit 1
fi

echo "Checking Git submodules..."

git -C "$DOTFILES_DIR" submodule status |
    while IFS= read -r line; do
        case "$line" in
            -*|+*|U*)
                echo "Error: submodule is not initialized correctly:" >&2
                echo "$line" >&2
                exit 1
                ;;
        esac
    done

echo "Deploying Zsh configuration..."

if ! stow --verbose --dir="$DOTFILES_DIR" --target="$HOME" zsh; then
    echo "Error: Stow deployment failed." >&2
    exit 1
fi

echo "Installation complete."
