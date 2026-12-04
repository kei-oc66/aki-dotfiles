unreal() {
    local project=""
    [ -n "$1" ] && project=$(realpath "$1")
    local cmd
    cmd=$(printf '%q ' env \
        __NV_PRIME_RENDER_OFFLOAD=1 \
        __GLX_VENDOR_LIBRARY_NAME=nvidia \
        __VK_LAYER_NV_optimus=NVIDIA_only \
        SDL_VIDEODRIVER=x11 \
        ./Engine/Binaries/Linux/UnrealEditor ${project:+"$project"})
    setsid nix run "$HOME/.aki-dotfiles/nix#unrealFHS" -- \
        -c "cd \"$HOME/UnrealEngine\" && exec $cmd" \
        > /tmp/unreal.log 2>&1 < /dev/null &
    disown 2>/dev/null || true
}

gomode() {
    case "$1" in
      perf|performance)
        asusctl profile set Performance
        echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null
        echo "Switched to Performance (EC + governor)"
        ;;
      balanced)
        asusctl profile set Balanced
        echo powersave | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null
        echo "Switched to Balanced (EC + governor)"
        ;;
      quiet|save|powersave)
        asusctl profile set Quiet
        echo powersave | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null
        echo "Switched to Quiet/Powersave (EC + governor)"
        ;;
      *)
        echo "Usage: gomode [perf|balanced|quiet]"
        ;;
    esac
}

UE_ENGINE="$HOME/UnrealEngine"

uebuild() {
    local proj=$(ls "$PWD"/*.uproject | head -n1)
    local name=$(basename "$proj" .uproject)
    "$UE_ENGINE/Engine/Build/BatchFiles/RunUBT.sh" "${name}Editor" Linux "${1:-Development}" -project="$proj" -NoHotReload -waitmutex
}

ueclang() {
    local proj
    proj=$(find "$PWD" -maxdepth 1 -name "*.uproject" -print -quit)

    if [[ -z "$proj" ]]; then
        echo "Error: No .uproject found in $PWD"
        return 1
    fi

    local name
    name=$(basename "$proj" .uproject)

    "$UE_ENGINE/Engine/Build/BatchFiles/RunUBT.sh" \
        -mode=GenerateClangDatabase \
        -project="$proj" \
        "${name}Editor" Linux Development || return 1

    cp "$UE_ENGINE/compile_commands.json" "$PWD/compile_commands.json" || return 1

    echo "Compilation database copied for $name"
}

#__devshell_ps1() {
#    local base='\[\e[38;2;53;107;69m\][\[\e[38;2;255;255;255m\]\u%pill:\w\[\e[38;2;53;107;69m\]]\[\e[0m\]\$ '
#  if [ -n "$DEVSHELL_NAME" ]; then
#    PS1="(\[\e[1;36m\]$DEVSHELL_NAME\[\e[0m\]) $base"
#  else
#    PS1="$base"
#  fi
#}

#PROMPT_COMMAND="__devshell_ps1${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
