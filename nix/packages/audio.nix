{ pkgs, ... }:

with pkgs;
[
  (symlinkJoin {
    name = "lmms";
    paths = [ lmms ];
    nativeBuildInputs = [ makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/lmms \
        --set PIPEWIRE_LATENCY 1024/48000 \
        --set PULSE_LATENCY_MSEC 60
    '';
  })
]
