{ pkgs, ... }:

{
  # Install SwayNC package
  home.packages = [ pkgs.swaynotificationcenter ];

  # Configure SwayNC directory structures cleanly via Home Manager
  xdg.configFile."swaync/config.json".text = builtins.toJSON {
    "$schema" = "${pkgs.swaynotificationcenter}/etc/xdg/swaync/configSchema.json";
    "positionX" = "right";
    "positionY" = "top";
    "layer" = "top";
    "control-center-layer" = "top";
    "layer-shell" = true;
    "cssPriority" = "application";
    "timeout" = 4;
    "timeout-low" = 2;
    "timeout-critical" = 6;
    "notification-window-width" = 350;
    "keyboard-shortcuts" = true;
    "image-visibility" = "always";
    "transition-time" = 200;
    "hide-on-clear" = true;
    "hide-on-action" = true;
    "script-fail-notifications" = true;
  };

  # The CSS Styling: Handles Tokyo Night/Catppuccin transparency and the Cyan outer-glow index
  xdg.configFile."swaync/style.css".text = ''
    * {
      font-family: "JetBrainsMono Nerd Font";
      font-weight: 500;
    }

    /* The individual floating popup toast notification block */
    .notification {
      background-color: rgba(26, 27, 38, 0.85); /* Dark Glassmorphism translucent background */
      border: 2px solid #00E2C7; /* Electric Cyan accent outline */
      border-radius: 12px;
      margin: 8px;
      padding: 12px;
      color: #a9b1d6;
      /* Cyan neon drop shadow glow filter mapping */
      box-shadow: 0 0 14px rgba(0, 226, 199, 0.35);
    }

    .notification-content {
      margin-top: 4px;
    }

    .notification-default-image {
      color: #00FF99; /* Icons turn Neon Mint Green */
      background: none;
    }

    .notification-title {
      color: #00E2C7; /* Titles shine sharp Cyan */
      font-size: 15px;
    }

    .notification-body {
      color: #c0caf5;
      font-size: 13px;
    }

    /* The Master Control Center Sidebar overlay panel layout */
    .control-center {
      background-color: rgba(21, 22, 30, 0.9);
      border-left: 2px solid #00E2C7;
      padding: 16px;
    }

    .control-center-header {
      padding: 8px;
      color: #00FF99;
    }

    .widget-title > label {
      font-size: 18px;
      color: #00E2C7;
    }

    .clear-all-button {
      background: rgba(30, 32, 48, 0.8);
      border: 1px solid #00FF99;
      color: #00FF99;
      border-radius: 8px;
      padding: 6px;
    }

    .clear-all-button:hover {
      background: rgba(0, 255, 153, 0.15);
    }
  '';
}
