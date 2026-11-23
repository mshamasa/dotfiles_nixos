{ pkgs, ... }:

{
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs # extra wlroots screen capture source
      obs-pipewire-audio-capture
      obs-vaapi # AMD hardware encoding via VA-API
    ];
  };
}
