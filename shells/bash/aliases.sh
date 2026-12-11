alias rebuild="sudo nixos-rebuild switch --flake ~/.aki-dotfiles/nix#nixos-aki"
alias test-rebuild='nix build --out-link /tmp/nixos-test-result ~/.aki-dotfiles/nix#nixosConfigurations.nixos-aki.config.system.build.toplevel'
alias check-flake='nix flake check ~/.aki-dotfiles/nix --no-build'
alias gpurun="__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia __VK_LAYER_NV_optimus=NVIDIA_only"
alias cleang="sudo nix-collect-garbage -d"
alias ll='ls -lah'

