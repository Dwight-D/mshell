# Shell-safe quoting of arbitrary tokens
function token_quote() {
    local quoted=()
    for token; do
        quoted+=("$(printf '%q' "$token")")
    done
    printf '%s\n' "${quoted[*]}"
}

# Find and run the nearest dev.sh up the tree
function dev() {
    local bin
    bin=$(find . -name dev.sh)
    if (( $(echo "$bin" | wc -l) > 1 )); then
        echo "Ambiguous: multiple dev.sh found:"
        echo "$bin"
        return 1
    fi
    if [[ -x "$bin" ]]; then
        (cd "$(dirname "$bin")" && "./$(basename "$bin")" "$@")
    else
        echo "dev.sh not found or not executable: $bin"
        return 1
    fi
}

# Print an Authorization: Bearer header from a token file
function auth() {
    local token_path="${1:-token.hex}"
    echo "Authorization: Bearer $(cat "$token_path")"
}

# Extract access_token field from JSON on stdin
function extract_token() {
    jq '.access_token' | tr -d '"'
}

# Wrap stdin as a JSON text payload
function twrap() {
    local text
    text=$(cat)
    printf '%s' "$text" | sed -z 's|\n|\\n|g' | sed -E 's|^(.*)$|{ "text": "\1"}|'
}
