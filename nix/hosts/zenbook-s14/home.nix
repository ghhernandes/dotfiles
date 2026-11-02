{ self, pkgs, ... }:

{
  imports = with self.homeModules; [
    common
    cli
    git
    zsh
    cliHardware
    gui
    kitty
    fonts
    dev
    plasma
    ai
    reverseEngineering
  ];

  # Fresh install on NixOS 26.05, so adopt the 26.05 home-manager defaults
  # (the shared common.nix baseline of 25.11 covers the older hosts).
  home.stateVersion = "26.05";

  # Free edition. Native Wayland is unsupported (qtwayland mismatch); if it
  # fails to start, run it as `QT_QPA_PLATFORM=xcb davinci-resolve`. It finds
  # the GPU through the OpenCL runtime set in the host's hardware.graphics.
  home.packages = [ pkgs.davinci-resolve ];
}
