{ config, pkgs, ... }:

let
  # Reusable notification header to minimize layout clutter
  syncFlag = "-h string:x-canonical-private-synchronous:sys-notify";

  # Nix-native script compilation to protect multi-line logic from Hyprland string truncation
  brightnessUp = pkgs.writeShellScript "brightness-up" ''
    ${pkgs.brightnessctl}/bin/brightnessctl set +10%
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i display-brightness-symbolic -u low \
      "Brightness" "Level: $(${pkgs.brightnessctl}/bin/brightnessctl -m | cut -d',' -f4)"
  '';

  brightnessDown = pkgs.writeShellScript "brightness-down" ''
    ${pkgs.brightnessctl}/bin/brightnessctl set 10%-
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i display-brightness-symbolic -u low \
      "Brightness" "Level: $(${pkgs.brightnessctl}/bin/brightnessctl -m | cut -d',' -f4)"
  '';

  kbdBrightnessUp = pkgs.writeShellScript "kbd-brightness-up" ''
    ${pkgs.brightnessctl}/bin/brightnessctl -d smc::kbd_backlight set +10%
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i keyboard-brightness-symbolic -u low \
      "Keyboard Light" "Level: $(${pkgs.brightnessctl}/bin/brightnessctl -d smc::kbd_backlight -m | cut -d',' -f4)"
  '';

  kbdBrightnessDown = pkgs.writeShellScript "kbd-brightness-down" ''
    ${pkgs.brightnessctl}/bin/brightnessctl -d smc::kbd_backlight set 10%-
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i keyboard-brightness-symbolic -u low \
      "Keyboard Light" "Level: $(${pkgs.brightnessctl}/bin/brightnessctl -d smc::kbd_backlight -m | cut -d',' -f4)"
  '';

  volumeUp = pkgs.writeShellScript "volume-up" ''
    ${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i audio-volume-high-symbolic -u low \
      "Volume" "Level: $(${pkgs.wireplumber}/bin/wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d%%", $2 * 100}')"
  '';

  volumeDown = pkgs.writeShellScript "volume-down" ''
    ${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i audio-volume-low-symbolic -u low \
      "Volume" "Level: $(${pkgs.wireplumber}/bin/wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d%%", $2 * 100}')"
  '';

  volumeMute = pkgs.writeShellScript "volume-mute" ''
    ${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i audio-volume-muted-symbolic \
      "Volume State" "Toggled Audio Output Mute"
  '';

  capsToggle = pkgs.writeShellScript "caps-toggle" ''
    sleep 0.05
    if cat /sys/class/leds/*capslock*/brightness 2>/dev/null | grep -q 1; then
      ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i input-keyboard -u low "Caps Lock" "Enabled"
    else
      ${pkgs.libnotify}/bin/notify-send ${syncFlag} -i input-keyboard -u low "Caps Lock" "Disabled"
    fi
  '';
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;

    settings = {
      "$mod" = "SUPER";
      "$terminal" = "kitty";
      "$fileManager" = "thunar";
      "$menu" = "rofi -show drun";

      monitor = ",preferred,auto,1.25";

      exec-once = [
        "waybar"
        "swaync"
        "nm-applet"
        "udiskie &"
        "pkill awww-daemon; sleep 1.0; awww-daemon & sleep 0.5 && awww img ${pkgs.nixos-artwork.wallpapers.nineish.gnomeFilePath}"];

      bind = [
        "$mod, RETURN, exec, $terminal"
        "$mod, Q, killactive"
        "$mod, E, exec, $fileManager"
        "$mod, D, exec, $menu"
        "$mod, F, fullscreen"

        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
	"$mod, 7, workspace, 7"



        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
	"$mod SHIFT, 6, movetoworkspace, 6"
	"$mod SHIFT, 7, movetoworkspace, 7"
];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      bindel = [
        ", XF86MonBrightnessUp, exec, ${brightnessUp}"
        ", XF86MonBrightnessDown, exec, ${brightnessDown}"
        ", XF86KbdBrightnessUp, exec, ${kbdBrightnessUp}"
        ", XF86KbdBrightnessDown, exec, ${kbdBrightnessDown}"
        ", XF86AudioRaiseVolume, exec, ${volumeUp}"
        ", XF86AudioLowerVolume, exec, ${volumeDown}"
      ];

      bindl = [
        ", XF86AudioMute, exec, ${volumeMute}"
        ", Caps_Lock, exec, ${capsToggle}"
      ];

      input = {
        kb_layout = "us";
        follow_mouse = 1;
        touchpad = {
          natural_scroll = false;
        };
      };

       general = {
         gaps_in = 5;
         gaps_out = 10;
         border_size = 2;
        
         # FIXED: Removed '45deg' so the animation engine can freely rotate the gradient
         # "col.active_border" = "rgba(00E2C7ff) rgba(00FF99ff) rgba(00E2C7ff) 45deg";
	 "col.active_border" = "rgba(5277c3ff) rgba(00000000) rgba(7ebae4ff) rgba(00000000) 45deg";
         # "col.inactive_border" = "rgba(00E2C733) rgba(00FF9933) rgba(00E2C733)";
	 "col.inactive_border" = "rgba(00000000)";
        
         resize_on_border = false;
         allow_tearing = false;
         layout = "dwindle";
       };

      decoration = {
        rounding = 8;
        active_opacity = 1.0;
        inactive_opacity = 0.6;

	dim_inactive = true;
	dim_strength = 0.25;

        shadow = {
          enabled = true;
          range = 28;
          render_power = 8;
          color = "rgba(0, 226, 199, 0.15)";
	  color_inactive = "rgba(0, 0, 0, 0)";
        };

        blur = {
          enabled = true;
          size = 8;
          passes = 4;
          vibrancy = 0.1696;
          new_optimizations = true;
          xray = false;
          ignore_opacity = true;
        };
      };

      # NEW: Integrated LimeFrenzy Animation Configuration
      animations = {
        enabled = true;
        
        bezier = [
          "default, 0.12, 0.92, 0.08, 1.0"
          "wind, 0.12, 0.92, 0.08, 1.0"
          "overshot, 0.18, 0.95, 0.22, 1.03"
          "liner, 1, 1, 1, 1"
        ];

        animation = [
          "windows, 1, 5, wind, popin 60%"
          "windowsIn, 1, 6, overshot, popin 60%"
          "windowsOut, 1, 4, overshot, popin 60%"
          "windowsMove, 1, 4, overshot, slide"
          "layers, 1, 4, default, popin"
          "fadeIn, 1, 7, default"
          "fadeOut, 1, 7, default"
          "fadeSwitch, 1, 7, default"
          "fadeShadow, 1, 7, default"
          "fadeDim, 1, 7, default"
          "fadeLayers, 1, 7, default"
          "workspaces, 1, 5, overshot, slidevert"
          "border, 1, 1, liner"
          "borderangle, 1, 24, liner, once"
        ];
      };

      windowrule = [ ];

      dwindle = {
        preserve_split = true;
      };

      master = {
        new_status = "master";
      };

      gestures = { };
    };
  };
}
