{ pkgs, ... }:

{
  layer = "top";
  position = "top";
  height = 40;

  "margin-top" = 10;
  "margin-left" = 15;
  "margin-right" = 15;
  "margin-bottom" = 0;

  spacing = 10;

  "modules-left" = [ "hyprland/workspaces" "cava" ];
  "modules-center" = [ "clock" "custom/weather" ];
  "modules-right" = [ "pulseaudio" "network" "battery" "custom/power" ];

  "hyprland/workspaces" = {
    "disable-scroll" = true;
    "all-outputs" = true;

    format = "{icon}";

    "format-icons" = {
      "1" = "一";
      "2" = "二";
      "3" = "三";
      "4" = "四";
      "5" = "五";
      default = "〇";
    };
  };

  cava = {
    framerate = 60;
    autosens = 1;
    bars = 12;

    lower_cutoff_freq = 50;
    higher_cutoff_freq = 10000;

    method = "pulse";
    source = "auto";

    stereo = true;
    bar_delimiter = 0;

    noise_reduction = 0.77;
    input_delay = 2;

    "format-icons" = [
      " "
      "▂"
      "▃"
      "▄"
      "▅"
      "▆"
      "▇"
      "█"
    ];
  };

  clock = {
    format = "{:%I:%M %p}";
    "format-alt" = "{:%A, %B %d, %Y}";
    "tooltip-format" = "<tt><small>{calendar}</small></tt>";
  };

  "custom/weather" = {
    format = "{}";
    tooltip = true;
    interval = 1800;

    exec = "${pkgs.curl}/bin/curl -s 'wttr.in/?format=1'";
    "return-type" = "text";
  };

  pulseaudio = {
    format = "{icon} {volume}%";
    "format-muted" = "󰝟 Muted";

    "format-icons" = {
      default = [ "󰕿" "󰖀" "󰕾" ];
    };

    "on-click" = "pavucontrol";
  };

  network = {
    "format-wifi" = "󰖩 {essid}";
    "format-ethernet" = "󰈀 Wired";
    "format-disconnected" = "󰖪 Disconnected";

    "tooltip-format" = "{ifname} via {gwaddr}";
  };

  battery = {
    states = {
      warning = 20;
      critical = 10;
    };

    format = "{icon} {capacity}%";
    "format-charging" = "󰂄 {capacity}%";
    "format-plugged" = " {capacity}%";

    "format-icons" = [
      "󰂎"
      "󰁺"
      "󰁻"
      "󰁼"
      "󰁽"
      "󰁾"
      "󰁿"
      "󰂀"
      "󰂁"
      "󰂂"
      "󰁹"
    ];
  };

  "custom/power" = {
    format = "⏻";
    "on-click" = "wlogout -b 2";
    tooltip = false;
  };
}
