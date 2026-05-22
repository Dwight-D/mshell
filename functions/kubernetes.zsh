# Get the first ready pod name for an app label in a namespace
# Usage: kpod <app-label> [namespace]
function kpod() {
    local target=$1
    local ns=${2:?Usage: kpod <app-label> <namespace>}
    kubectl -n "$ns" get pods -l "app=$target" --no-headers=true | grep -v "0/" | cut -d " " -f 1
}
