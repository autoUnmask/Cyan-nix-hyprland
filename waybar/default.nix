# waybar/default.nix
{ config, pkgs, ... }:

let
  # Import the configuration layout and style definitions
  waybarConfig = import ./config.nix { };
  waybarStyle = import ./style.nix { };
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = true; # Handshakes with Hyprland session components
    
    # settings = waybarConfig;
    settings = {
      mainBar = import ./config.nix { inherit pkgs; };
    };

    # style = waybarStyle;
    style = import ./style.nix;
  };

  # Attaching related desktop applets cleanly alongside the bar setup
  home.packages = with pkgs; [
    # rofi
    networkmanagerapplet
    pavucontrol
  ];
}
