# Luke's config for the Zoomer Shell
# Edited by Teb0so

# Fastfetch

if [[ -o interactive ]]; then
    if command -v fastfetch > /dev/null; then
        fastfetch
    fi
fi

# Enable colors and change prompt:

hostname=$(hostname)

case "$hostname" in
    localhost) PS1='[%F{magenta}%1~%f]$ ' ;;
    skyrim)    PS1='%F{grey}%B[%F{blue}%n%F{grey}@%F{blue}%m%f %F{magenta}%1~%f%F{grey}]%f%B$ ' ;;
    highrock)  PS1='%F{grey}%B[%F{green}%n%F{grey}@%F{green}%m%f %F{magenta}%1~%f%F{grey}]%f%B$ ' ;;
    cyrodiil)  PS1='%F{grey}%B[%F{red}%n%F{grey}@%F{red}%m%f %F{magenta}%1~%f%F{grey}]%f%B$ ' ;;
    *)         PS1='%F{grey}%B[%F{grey}%n%F{grey}@%F{grey}%m%f %F{magenta}%1~%f%F{grey}]%f%B$ ' ;;
esac

# History in cache directory:
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zshhistory

# Read man pages in nvim
if command -v nvim > /dev/null; then
    export MANPAGER="nvim +Man!"
fi

# Basic auto/tab complete:
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)		# Include hidden files.

# vi mode
bindkey -v

bindkey -M viins '^W' backward-kill-word
bindkey -M vicmd '^W' backward-kill-word

bindkey -M viins '^H' backward-delete-char
bindkey -M vicmd '^H' backward-delete-char

export KEYTIMEOUT=1

# Use vim keys in tab complete menu:
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -v '^?' backward-delete-char

# Change cursor shape for different vi modes.
function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]] ||
     [[ $1 = 'block' ]]; then
    echo -ne '\e[1 q'
  elif [[ ${KEYMAP} == main ]] ||
       [[ ${KEYMAP} == viins ]] ||
       [[ ${KEYMAP} = '' ]] ||
       [[ $1 = 'beam' ]]; then
    echo -ne '\e[5 q'
  fi
}
zle -N zle-keymap-select
zle-line-init() {
    zle -K viins # initiate `vi insert` as keymap (can be removed if `bindkey -V` has been set elsewhere)
    echo -ne "\e[5 q"
}
zle -N zle-line-init
echo -ne '\e[5 q' # Use beam shape cursor on startup.
preexec() { echo -ne '\e[5 q' ;} # Use beam shape cursor for each new prompt.

# Source fzf and configure
if command -v nvim > /dev/null; then
    source <(fzf --zsh)
fi

# Aliases

# Void linux xbps

if command -v xbps-query > /dev/null; then
    # Update
    alias xup='sudo xbps-install -Su'

    # install
    alias xin='sudo xbps-install -S'

    # remove
    alias xrm='sudo xbps-remove -R'

    # search
    alias xser='xbps-query -Rs'

    # remove orfans
    alias xclean='sudo xbps-remove -Oo'
fi

# nvim = vi
alias vi='nvim'

# lazygit = lz
alias lz='lazygit'
 
# rr = ranger
alias rr='ranger'

# ls
alias ls='ls --color=tty'
alias la='ls -a --color=tty'
alias ll='ls -lha --color=tty'

# Grep
alias grep='grep --color=tty'

# Tmux
alias ta='tmux attach-session'
alias tx='tmux'

# Find book with fzf
alias book='cd ~/Books && zathura ~/Books/"$(fzf)" && cd -'

# To clipboard
alias clipb='xclip -selection clipboard'

# Apt
if command -v apt; then
    alias inst='sudo apt install --no-install-recommends'
    alias remv='sudo apt autoremove'
fi

# Open glow in notes directory
# alias notes='cd $HOME/Notes && nvim ./ && cd -'

# Load other aliases.
[ -f "$HOME/.aliasrc" ] && source "$HOME/.aliasrc"

# Load zsh-syntax-highlighting; should be last.

if [[ -e /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
elif [[ -e /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh # Debian
elif [[ -e /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh # FreeBSD
fi
