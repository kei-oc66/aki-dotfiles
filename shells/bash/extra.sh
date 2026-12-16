UE_ENGINE="$HOME/UnrealEngine"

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

uebuild() {
    local proj
    proj=$(find "$PWD" -maxdepth 1 -name "*.uproject" -print -quit)

    if [[ -z "$proj" ]]; then
        echo "Error: No .uproject found"
        return 1
    fi

    local name
    name=$(basename "$proj" .uproject)

    local cmd
    cmd=$(printf '%q ' \
        "$UE_ENGINE/Engine/Build/BatchFiles/RunUBT.sh" \
        "${name}Editor" Linux "${1:-Development}" \
        "-project=$proj" -NoHotReload -waitmutex)

    nix run "$HOME/.aki-dotfiles/nix#unrealFHS" -- \
        -c "cd \"$UE_ENGINE\" && exec $cmd" \
        2>&1 | tee build.log | sed -u -E \
            -e 's/(error:|fatal error:)/\x1b[1;31m\1\x1b[0m/Ig' \
            -e 's/(warning:)/\x1b[1;33m\1\x1b[0m/Ig'

    local -a status=("${PIPESTATUS[@]}")
    return "${status[0]}"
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

unreal-build-env() {
  local out
  out=$(nix-build --no-out-link -E '
    import /home/aki/.aki-dotfiles/nix/devshells/unreal.nix {
      pkgs = import <nixpkgs> {};
      dotfilesDir = "$HOME/.aki-dotfiles";
    }') || return
  "$out/bin/unreal-build-env" "$@"
}

_auto_unreal() {
  local status=$?
  local proj="$HOME/Documents/Unreal Projects"

  if [[ $PWD != "$_last_dir" ]]; then
    _last_dir=$PWD
    if [[ "$PWD/" == "$proj/"* ]]; then
      if [[ $DEVSHELL_NAME != "unreal shell" ]]; then
        local back=$(mktemp)
        AUTO_FHS_FILE=$back unreal-build-env
        [[ -s $back ]] && cd "$(cat "$back")"
        rm -f "$back"
        _last_dir=$PWD
      fi
    elif [[ -n $AUTO_FHS_FILE && -z $(jobs -p) ]]; then
      pwd > "$AUTO_FHS_FILE"
      exit
    fi
  fi
  return $status
}
PROMPT_COMMAND="_auto_unreal${PROMPT_COMMAND:+;$PROMPT_COMMAND}"

uemacs() {
  unreal-build-env -c 'exec emacs "$@"' emacs "$@"
}

go-shell() {
    local flake="$HOME/.aki-dotfiles/nix"

    if [ -z "$1" ]; then
        echo "Usage: go-shell <name>"
        echo "Available:"
        nix eval --raw "$flake#devShells.$(nix eval --impure --raw --expr builtins.currentSystem)" \
            --apply 'x: builtins.concatStringsSep "\n" (builtins.attrNames x)' 2>/dev/null
        echo
        return 1
    fi

    nix develop "$flake#$1" -c "$SHELL"
}
