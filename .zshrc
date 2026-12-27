# brew
if [[ -f /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=$HISTSIZE
# https://github.com/rothgar/mastering-zsh/blob/master/docs/config/history.md
setopt EXTENDED_HISTORY     # Write the history file in the ':start:elapsed;command' format.
setopt SHARE_HISTORY        # Share history between all sessions (incremental append + import).
setopt HIST_IGNORE_ALL_DUPS # Delete an old recorded event if a new event is a duplicate.
setopt HIST_IGNORE_SPACE    # Do not record an event starting with a space.
setopt HIST_VERIFY          # Do not execute immediately upon history expansion.
setopt HIST_NO_STORE        # Don't store history commands

# paths
PLUGIN_DIR="$HOME/.config/plugins"
typeset -U path
path=("$HOME/.local/bin" $path)
path=("$HOME/.cargo/bin" $path)
path=("$HOME/go/bin" $path)

# zsh
autoload -Uz compinit && compinit
bindkey '^[[1;5C' forward-word  # ctrl-right
bindkey '^[[1;5D' backward-word # ctrl-left

# aliases
alias h='cd ~'
alias desk='cd ~/Desktop'
alias g='cd ~/git'
alias ppwd='pwd -P'
alias ..='cd ..'
alias drop='cd ~/Library/CloudStorage/Dropbox/'
alias clear='printf "\033c"'
alias act='source .venv/bin/activate'

# deja
if command -v deja >/dev/null 2>&1; then
    export DEJA_CYCLE_KEY= # disable tab keybind
    export DEJA_EMPTY=off
    eval "$(deja init zsh)"
fi

# eza
if command -v eza >/dev/null 2>&1; then
    EZA_OPTIONS='--color=auto --icons=auto --all --reverse'
    EZA_LONG_OPTIONS="$EZA_OPTIONS --long --sort=modified --header --time-style='+%Y %b %e %R' --octal-permissions"
    alias l="eza $EZA_OPTIONS"
    alias ll="eza $EZA_LONG_OPTIONS"
    alias llt="eza $EZA_LONG_OPTIONS --tree --level=2"
    alias lls="eza $EZA_LONG_OPTIONS --total-size"
fi

# fzf
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
    export FZF_DEFAULT_OPTS='--no-multi --border=sharp --height 40% --preview-window=hidden'

    # fd
    if command -v fd >/dev/null 2>&1; then
        export FZF_DEFAULT_COMMAND='fd --type file --type l --hidden --exclude .git'
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
    fi

    # history
    export FZF_CTRL_R_OPTS='--info=hidden'
    bindkey '^[[A' fzf-history-widget

    # fzf-tab-completion https://github.com/lincheney/fzf-tab-completion
    source "$PLUGIN_DIR/fzf-tab-completion/zsh/fzf-zsh-completion.sh"
fi

# starship
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

# claude
if command -v claude >/dev/null 2>&1; then
    alias c='claude'
    # alias cc='claude agents --cwd .'
    alias cc='agents'
    alias ccc='claude --continue'
fi

# vscode
if command -v code >/dev/null 2>&1; then
    export EDITOR='code --wait'
    export VISUAL="$EDITOR"
fi

# zsh syntax highlighting
if command -v zsh-patina >/dev/null 2>&1; then
    eval "$(/opt/homebrew/bin/zsh-patina activate)"
fi

# zoxide
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"

    # zoxide_fzf
    zoxide_fzf() {
        zi
        zle reset-prompt
    }
    zle -N zoxide_fzf
    bindkey '^o' zoxide_fzf
fi
