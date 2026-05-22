MSHELL_DIR="${${(%):-%x}:A:h}"

source "$MSHELL_DIR/env.zsh"
source "$MSHELL_DIR/binds.zsh"
source "$MSHELL_DIR/aliases.zsh"

for _f in "$MSHELL_DIR/functions"/*.zsh; do
    source "$_f"
done
unset _f

if [[ "$OSTYPE" == linux* ]]; then
    source "$MSHELL_DIR/os/linux.zsh"
elif [[ "$OSTYPE" == darwin* ]]; then
    source "$MSHELL_DIR/os/mac.zsh"
fi
