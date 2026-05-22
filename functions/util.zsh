# Symlink a file into ~/bin using its resolved absolute path
function binlink() {
    local full_path
    full_path=$(readlink -f "$1") || { echo "Failed to resolve path"; return 1; }
    ln -sv "$full_path" "$HOME/bin/"
}

# Read a markdown file in the terminal (requires pandoc + lynx)
function rmd() {
    pandoc "$1" | lynx -stdin
}
