function get_git_branch() {
    git rev-parse --abbrev-ref HEAD 2>/dev/null
}

# Last path component of branch name (e.g. feature/FOO-123 -> FOO-123)
function get_git_branch_ticket_name() {
    get_git_branch | sed 's|.*/||'
}

# List modified files, optionally excluding a pattern
function gmod() {
    if [[ -z "$1" ]]; then
        git status | grep modified | tr -s " " | cut -d " " -f 2
    else
        git status | grep modified | tr -s " " | cut -d " " -f 2 | grep -v "$1"
    fi
}

# List untracked files
function gunt() {
    git status -s | grep "??" | cut -f 2 -d " "
}

# Append files to .gitignore (must be run in repo root)
function ignore() {
    if [[ ! -e .git ]]; then
        echo "Not a git repository"
        return 1
    fi
    for file in "$@"; do
        echo "$file" >> .gitignore
    done
}
