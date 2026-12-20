### prompt colors ###
autoload -U colors
colors

### zsh completion
autoload -Uz compinit
compinit -u

### zsh mv
autoload -Uz zmv

### other
export EDITOR=$(which vim)
#export DISPLAY=:0.0

### history
export HISTFILE=${HOME}/.zsh_history
export HISTSIZE=100000
export SAVEHIST=100000
setopt hist_ignore_dups
setopt EXTENDED_HISTORY
function hist-all { history -E 1 }

### alias ###
# GNU ls (Linux) は --color、BSD ls (mac) は -G で色付け
if ls --color=auto / > /dev/null 2>&1; then
    alias ls='ls -F --color=auto'
else
    alias ls='ls -GF'
fi
alias ll='ls -l'
alias la='ls -a'
alias l='ls'
alias rezsh='source ~/.zshrc'
alias zshrc='vim $HOME/.zshrc'

### bind key ###
bindkey -e
bindkey "[3~" delete-char

### cd function ###
function cd() {
	builtin cd $@ && ls;
}

### gitignore.io ###
function gi() {
    curl -L -s https://www.gitignore.io/api/$@;
}

### Check exists command ###
function exists_cmd() {
    type -a $1 > /dev/null 2>&1;
}

### tmux ###
if (( $+commands[tmux] )) && [[ -z "$TMUX" && -n "$PS1" ]]; then
    # 既存セッションにアタッチ、なければ新規作成
    tmux attach || tmux new-session
    # SSH経由のときは、デタッチ（またはtmux終了）でシェルごと抜ける
    [[ -n "$SSH_CONNECTION" ]] && exit
fi

### Added by the Heroku Toolbelt
export PATH="/usr/local/heroku/bin:$PATH"
export PATH=$PATH:/home/komekome09/.local/bin

type direnv > /dev/null 2>&1 && eval "$(direnv hook zsh)"
[[ -s $HOME/.pythonz/etc/bashrc ]] && source $HOME/.pythonz/etc/bashrc
export PATH=$PATH:$HOME/.nodebrew/current/bin

### show branch info
autoload -Uz add-zsh-hook
autoload -Uz vcs_info
setopt PROMPT_SUBST    # プロンプト表示ごとに変数を展開する

zstyle ':vcs_info:git:*' stagedstr "%F{yellow}!"
zstyle ':vcs_info:git:*' unstagedstr "%F{red}+"
zstyle ':vcs_info:*' formats '%F{green}[%b]%f'
zstyle ':vcs_info:*' actionformats '[%b|%a]'
_vcs_precmd () { vcs_info }  # vcs_info関数を呼び出す。vcs情報はformatsで整形され vcs_info_msg_0_ に挿入される
add-zsh-hook precmd _vcs_precmd # 上の関数をプロンプト表示前に実行させる

### prompt ###
PROMPT='%(?!%F{green}(*'\''v'\''*)%f!%F{cyan}(*'\'''o\''*%)%f) %{$fg[red]%}%n%{$reset_color%}@%{$fg[green]%}%m %{$fg_no_bold[yellow]%}%~ ${vcs_info_msg_0_} %{$reset_color%}%# '
export LSCOLORS=gxfxcxdxbxegedabagacad

if ! exists_cmd rustc; then
    source $HOME/.cargo/env
fi
       
#OS dependent
case $(uname) in
    Darwin*)
        echo "Darwin"
        [[ -f "$HOME/.zshrc.darwin" ]] && . "$HOME/.zshrc.darwin"
        ;;
    Linux*)
        echo "Linux"
        [[ -f "$HOME/.zshrc.linux" ]] && . "$HOME/.zshrc.linux"
        if [[ $(uname -r) == *microsoft* ]]; then
            [[ -f "$HOME/.zshrc.wsl" ]] && . "$HOME/.zshrc.wsl"
        fi
        ;;
esac
