export XDG_CONFIG_HOME="$HOME/.config"

function soundup() {
    systemctl --user restart wireplumber pipewire pipewire-pulse
}
