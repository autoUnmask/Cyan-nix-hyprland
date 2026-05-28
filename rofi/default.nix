# rofi/default.nix
{ config, pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    # Crucial: Use the Wayland fork for Hyprland
    package = pkgs.rofi; 
    
    # Point directly to our dedicated Rasi file
    theme = ./theme.rasi;

    # Global Rofi configuration behavior
    extraConfig = {
      modi = "drun,run,window";
      show-icons = true;
      terminal = "kitty"; # Change this if you use foot/alacritty
      drun-display-format = "{icon} {name}";
      disable-history = false;
      hide-scrollbar = true;
      display-drun = "   Apps ";
      display-run = "   Run ";
      display-window = " 󰕰  Window ";
    };
  };
}
