# cd up N directories
function up() {
    local counter=${1:-1}
    local dest=""
    while (( counter > 0 )); do
        dest+="../"
        (( counter-- ))
    done
    cd "$dest"
}

function tolower() {
    echo "$@" | awk '{ print tolower($0) }'
}

# cd and immediately list contents
function cd() {
    builtin cd "${@:-$HOME}" >/dev/null && ls
}

# Append a new alias to aliases.zsh and reload it
function mkalias() {
    if [[ $# -lt 2 ]]; then
        echo 'Usage: mkalias <name> <command>'
        return 1
    fi
    local name=$1
    shift
    echo "alias $name='$*'" >> "$MSHELL_DIR/aliases.zsh"
    source "$MSHELL_DIR/aliases.zsh"
}
