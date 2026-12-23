alias rebuild="sudo nixos-rebuild switch --flake ~/.aki-dotfiles/nix#aki-main"
alias test-rebuild='nix build --out-link /tmp/nixos-test-result ~/.aki-dotfiles/nix#nixosConfigurations.aki-main.config.system.build.toplevel'
alias check-flake='nix flake check ~/.aki-dotfiles/nix --no-build'
alias gpurun="__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia __VK_LAYER_NV_optimus=NVIDIA_only"
alias ll='ls -lah'

