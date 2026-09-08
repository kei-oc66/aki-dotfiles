unreal() {
    local project=""
    if [ -n "$1" ]; then
        project=$(realpath "$1" 2>/dev/null)
    fi
    setsid nix run "$HOME/.aki-dotfiles/nix#unrealFHS" -- -c "cd \"$HOME/UnrealEngine\" && exec ./Engine/Binaries/Linux/UnrealEditor \"$project\"" > /tmp/unreal.log 2>&1 < /dev/null &
    disown 2>/dev/null || true
}

PS1='\[\e[38;2;57;255;20m\][\[\e[0m\]\u@\h:\w\[\e[38;2;57;255;20m\]]\[\e[0m\]\$ '
