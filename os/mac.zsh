# Prefer GNU coreutils over BSD variants (requires: brew install coreutils grep gnu-sed)
alias cat='gcat'
alias cut='gcut'
alias grep='ggrep'
alias sed='gsed'

function notification() {
    osascript -e "display notification \"$2\" with title \"$1\""
}
