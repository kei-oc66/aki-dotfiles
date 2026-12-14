{ pkgs, ... }:

with pkgs;
[
  gcc
  clang-tools
  ormolu
  ghc
  csharp-ls
  dotnet-sdk_10

  (
    (unityhub.override {
      extraLibs = pkgs: [
        pkgs.ncurses
        pkgs.stdenv.cc.cc.lib
      ];
    }).overrideAttrs
      (old: {
        postFixup = (old.postFixup or "") + ''
          wrapProgram $out/opt/unityhub/unityhub \
            --prefix LD_LIBRARY_PATH : /usr/lib64
        '';
      })
  )
]
