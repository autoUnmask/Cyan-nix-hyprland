{ config, pkgs, ... }:

{
  home.username = "user";
  home.homeDirectory = "/home/user";

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  imports = [
    ./hyprland.nix
    ../waybar
    ../rofi
    ./wlogout.nix
    ./swaync.nix
  ];

  # Auto Brightness Daemon
  systemd.user.services.macbook-auto-brightness = {
    Unit = {
      Description = "MacBook adaptive brightness daemon";
      After = [ "graphical-session.target" ];
    };

    Service = {
      # Prevent startup race conditions with IIO devices
      ExecStartPre = "${pkgs.coreutils}/bin/sleep 8";

      ExecStart = let
        autoBrightness = pkgs.writeShellScriptBin "smooth-auto-brightness" ''
          #!/usr/bin/env bash
          set -euo pipefail

          SENSOR="/sys/bus/iio/devices/iio:device0/in_illuminance_input"
          POLL_INTERVAL=2

          MIN_BRIGHT=20
          MAX_BRIGHT=100
          THRESHOLD=4
          HISTORY_SIZE=5
          MAX_STEP_CHANGE=15

          LOG_FILE="/tmp/auto-brightness.log"
          history=()

          # Helper function for intermediate transitions
          smooth_brightness() {
            local current=$1
            local target=$2
            local step=2
            local delay=0.015

            if (( current < target )); then
              for ((b=current; b<=target; b+=step)); do
                ${pkgs.brightnessctl}/bin/brightnessctl -d intel_backlight set "$b%" -q
                sleep "$delay"
              done
            else
              for ((b=current; b>=target; b-=step)); do
                ${pkgs.brightnessctl}/bin/brightnessctl -d intel_backlight set "$b%" -q
                sleep "$delay"
              done
            fi
            # Ensure we lock in the precise final target
            ${pkgs.brightnessctl}/bin/brightnessctl -d intel_backlight set "$target%" -q
          }

          # Initialize rolling history
          for ((i=0; i<HISTORY_SIZE; i++)); do
            history+=(40)
          done

          while true; do
            if [[ ! -f "$SENSOR" ]]; then
              echo "[ERROR] Sensor missing" >> "$LOG_FILE"
              sleep 5
              continue
            fi

            lux=$(cat "$SENSOR" 2>/dev/null || echo 40)

            # Validate numeric sensor input
            if ! [[ "$lux" =~ ^[0-9]+$ ]]; then
              lux=40
            fi

            # Update rolling average
            history=("''${history[@]:1}" "$lux")

            sum=0
            for val in "''${history[@]}"; do
              ((sum += val))
            done

            avg_lux=$((sum / HISTORY_SIZE))

            # Brightness Mapping
            target=$(( (avg_lux * 2) + 20 ))

            # Clamp absolute boundaries
            if (( target < MIN_BRIGHT )); then
              target=$MIN_BRIGHT
            fi
            if (( target > MAX_BRIGHT )); then
              target=$MAX_BRIGHT
            fi

            current=$(
              ${pkgs.brightnessctl}/bin/brightnessctl \
                -d intel_backlight -m \
                | cut -d',' -f4 \
                | tr -d '%'
            )

            # Cap the maximum step change per polling cycle for a progressive curve
            if (( target > current + MAX_STEP_CHANGE )); then
              target=$((current + MAX_STEP_CHANGE))
            fi
            if (( target < current - MAX_STEP_CHANGE )); then
              target=$((current - MAX_STEP_CHANGE))
            fi

            diff=$((target - current))
            abs_diff=''${diff#-}

            # Trigger fade animation if difference exceeds our threshold
            if (( abs_diff >= THRESHOLD )); then
              smooth_brightness "$current" "$target"
            fi

            echo "lux=$lux avg=$avg_lux target=$target current=$current" >> "$LOG_FILE"
            sleep "$POLL_INTERVAL"
          done
        '';
      in "${autoBrightness}/bin/smooth-auto-brightness";

      Restart = "always";
      RestartSec = 3;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  # Shell
  programs.fish = {
    enable = true;

    # Disable the fish greeting
    interactiveShellInit = ''
      set fish_greeting
    '';

    # Declarative Aliases
    shellAliases = {
      lt = "tree";
    };

    shellAbbrs = {
      rebuild = "sudo -v && cd ${config.home.homeDirectory}/nixos-config && sudo nixos-rebuild switch --flake .#mbp2015 --show-trace --log-format internal-json |& nom --json";
    };
  };

  # Git
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "user";
        email = "you@example.com";
      };
    };
  };

  # GTK
  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    theme = {
      name = "Catppuccin-Macchiato";
    };
    gtk4.theme = config.gtk.theme;
  };

  # Cursors
  home.pointerCursor = {
    package = pkgs.catppuccin-cursors.macchiatoMauve;
    name = "Catppuccin-Macchiato-Mauve-Cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  home.sessionVariables = {
    XCURSOR_THEME = "Catppuccin-Macchiato-Mauve-Cursors";
    XCURSOR_SIZE = "24";
    HYPRCURSOR_THEME = "Catppuccin-Macchiato-Mauve-Cursors";
    HYPRCURSOR_SIZE = "24";
    GTK_THEME = "Catppuccin-Mocha-Standard-Teal-Dark";
  };

  # Kitty
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
    settings = {
      background_opacity = "0.85";
      dynamic_background_opacity = "yes";
      window_padding_width = "12";
      placement_strategy = "center";
      hide_window_decorations = "yes";

      background = "#1a1b26";
      foreground = "#a9b1d6";

      color0 = "#15161e"; color8 = "#414868";
      color1 = "#f7768e"; color9 = "#f7768e";
      color2 = "#00FF99"; color10 = "#00FF99";
      color3 = "#e0af68"; color11 = "#e0af68";
      color4 = "#00E2C7"; color12 = "#00F0FF";
      color5 = "#bb9af7"; color13 = "#bb9af7";
      color6 = "#00F0FF"; color14 = "#00F0FF";
      color7 = "#c0caf5"; color15 = "#c0caf5";

      cursor = "#00FF99";
      cursor_text_color = "#1a1b26";
      url_color = "#00F0FF";

      selection_foreground = "#1a1b26";
      selection_background = "#00E2C7";

      tab_bar_style = "fade";
      tab_fade = "1";
      active_tab_foreground = "#1a1b26";
      active_tab_background = "#00E2C7";
      active_tab_font_style = "bold";
      inactive_tab_foreground = "#a9b1d6";
      inactive_tab_background = "#15161e";

      repaint_delay = "8";
      input_delay = "1";
      sync_to_monitor = "yes";
    };
  };

  # Starship prompt
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      add_newline = true;
      format = ''
        [╭─](bold #00E2C7) $os$directory$git_branch$nix_shell
        [╰─](bold #00E2C7)$character
      '';

      os = {
        disabled = false;
        format = "[](fg:#00E2C7 bg:none)[$symbol](bg:#00E2C7 fg:#1a1a24)";
        symbols.NixOS = " ";
      };

      directory = {
        format = "[ $path ](bg:#00E2C7 fg:#1a1a24)[](fg:#00E2C7 bg:none) ";
        truncation_length = 3;
        truncation_symbol = "…/";
      };

      git_branch = {
        format = "[](fg:#00FF99 bg:none)[ $branch ](bg:#00FF99 fg:#1a1a24)[](fg:#00FF99 bg:none) ";
      };

      nix_shell = {
        format = "[](fg:#00F0FF bg:none)[ shell ](bg:#00F0FF fg:#1a1a24)[](fg:#00F0FF bg:none) ";
      };

      character = {
        success_symbol = "[  ](bold #00FF99)";
        error_symbol = "[  ](bold #f7768e)";
        vimcmd_symbol = "[  ](bold #00E2C7)";
      };
    };
  };

  # i3
  xsession.windowManager.i3 = {
    enable = true;
    config = {
      modifier = "Mod4";
      terminal = "kitty";
      keybindings = pkgs.lib.mkOptionDefault {
        "Mod4+Return" = "exec kitty";
        "Mod4+d" = "exec rofi -show drun";
      };
    };
  };

  programs.hyprlock.enable = true;

  home.packages = with pkgs; [
    thunar-volman
    discord
    vscode
    btop
    clight-gui
    fastfetch
    neovim
    tree
    awww
    dunst
    fish
    yazi
    rofi
    catppuccin-gtk
    papirus-icon-theme
    nerd-fonts.jetbrains-mono
    hyprlock
  ];
}
