{ pkgs, ... }:

(import    ./packages/development.nix { inherit pkgs; })
++ (import ./packages/desktop.nix     { inherit pkgs; })
++ (import ./packages/graphics.nix    { inherit pkgs; })
++ (import ./packages/gaming.nix      { inherit pkgs; })
++ (import ./packages/utilities.nix   { inherit pkgs; })
++ (import ./packages/audio.nix       { inherit pkgs; })

