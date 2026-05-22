bindkey -v
export KEYTIMEOUT=1

# Cursor shape per vi mode (DECSCUSR escape codes)
function _mshell_set_cursor() {
    case $KEYMAP in
        vicmd)      echo -ne '\e[1 q';;  # blinking block
        viins|main) echo -ne '\e[5 q';;  # blinking bar
    esac
}
zle -N zle-keymap-select _mshell_set_cursor
# Reset to bar on each new line
zle -N zle-line-init _mshell_set_cursor

autoload -Uz insert-last-word
zle -N insert-last-word
bindkey -M viins '^[lastarg' insert-last-word

# Horizontal word traversal (alt+b / alt+f)
bindkey -M viins '^[b' vi-backward-word
bindkey -M viins '^[f' vi-forward-word

# Word deletion
bindkey -M viins '^[dwb' backward-delete-word
bindkey -M viins '^[dwf' delete-word
bindkey '^K' kill-line

# Arrow key prefix history search
if [[ "${terminfo[kcuu1]}" != "" ]]; then
    autoload -U up-line-or-beginning-search up-line
    zle -N up-line-or-beginning-search
    bindkey -M viins "${terminfo[kcuu1]}" up-line-or-beginning-search
    bindkey -M vicmd "${terminfo[kcuu1]}" up-line
fi
if [[ "${terminfo[kcud1]}" != "" ]]; then
    autoload -U down-line-or-beginning-search down-line
    zle -N down-line-or-beginning-search
    bindkey -M viins "${terminfo[kcud1]}" down-line-or-beginning-search
    bindkey -M vicmd "${terminfo[kcud1]}" down-line
fi
