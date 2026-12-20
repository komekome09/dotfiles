#!/bin/bash
# dotfiles のシンボリックリンクを $HOME に張る。何度実行しても安全。
# - 既に正しいリンクがあれば何もしない
# - 実ファイルや別の場所へのリンクがあれば <名前>.bak.<日時> に退避してからリンクする
# マシン固有の設定は ~/.zshrc.local ~/.gitconfig.local ~/.tmux.conf.local ~/.vimrc.local に書く (管理外)
set -eu

DOTFILES=$(cd "$(dirname "$0")" && pwd)

link() {
    local src="$DOTFILES/$1" dst="$HOME/$2"
    if [[ -L $dst && $(readlink "$dst") == "$src" ]]; then
        echo "ok      $dst"
        return
    fi
    if [[ -e $dst || -L $dst ]]; then
        local bak="$dst.bak.$(date +%Y%m%d%H%M%S)"
        mv "$dst" "$bak"
        echo "backup  $dst -> $bak"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "link    $dst -> $src"
}

link zsh/.zshrc        .zshrc
link zsh/.zshrc.darwin .zshrc.darwin
link zsh/.zshrc.linux  .zshrc.linux
link zsh/.zshrc.wsl    .zshrc.wsl
link .vimrc            .vimrc
link .vimrc.dein       .vimrc.dein
link .gitconfig        .gitconfig
link .gitignore        .gitignore
link .tmux.conf        .tmux.conf
