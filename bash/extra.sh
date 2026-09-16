unreal() {
    local project=""
    if [ -n "$1" ]; then
        project=$(realpath "$1" 2>/dev/null)
    fi
    setsid nix run "$HOME/.aki-dotfiles/nix#unrealFHS" -- -c "cd \"$HOME/UnrealEngine\" && __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia __VK_LAYER_NV_optimus=NVIDIA_only DRI_PRIME=1 SDL_VIDEODRIVER=x11 exec ./Engine/Binaries/Linux/UnrealEditor \"$project\"" > /tmp/unreal.log 2>&1 < /dev/null &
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

PS1='\[\e[38;2;57;255;20m\][\[\e[0m\]\u@\h:\w\[\e[38;2;57;255;20m\]]\[\e[0m\]\$ '
