function hack() {
    while true; do
        clear
        echo "Hacking ${1:-target}, please wait..."
        echo -n "Progress: "
        for i in {1..10}; do
            echo -n .
            sleep 1
        done
    done
}
