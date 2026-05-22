# Run image with current directory mounted, then discard the container
function dvr() {
    local image=$1
    shift
    docker run --rm -t -i -v "$PWD:$PWD" -w "$PWD" "$image" "$@"
}

# Docker lifecycle management with confirmation prompts
function dr() {
    case $1 in
        kill)
            vared -p "Kill all running containers? " -c REPLY && echo
            [[ $REPLY =~ ^[Yy] ]] && docker kill $(docker ps -q)
            ;;
        rm)
            vared -p "Remove all stopped containers? " -c REPLY && echo
            [[ $REPLY =~ ^[Yy] ]] && docker container rm $(docker container ls -aq)
            ;;
        rmi)
            vared -p "Remove all images? " -c REPLY && echo
            [[ $REPLY =~ ^[Yy] ]] && docker image rm --force $(docker image ls -q)
            ;;
        rmv)
            vared -p "Remove dangling volumes? " -c REPLY && echo
            [[ $REPLY =~ ^[Yy] ]] && docker volume rm $(docker volume ls -q -f dangling=true)
            ;;
        nuke)
            vared -p "Stop containers, remove volumes and dangling data. Continue? " -c REPLY && echo
            if [[ $REPLY =~ ^[Yy] ]]; then
                yes | dr kill
                yes | dr rm
                yes | docker system prune --volumes
            fi
            ;;
        *)
            echo "Usage: dr <kill|rm|rmi|rmv|nuke>"
            ;;
    esac
}
