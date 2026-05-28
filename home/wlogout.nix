{ pkgs, ... }:

{
  programs.wlogout = {
    enable = true;
    
    # Swapped text out for clean font glyph identifiers
    layout = [
      {
        label = "lock";
        action = "hyprlock";
        text = "󰌾 Lock";
        keybind = "l";
      }
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "󰒲 Hibernate";
        keybind = "h";
      }
      {
        label = "logout";
        action = "hyprctl dispatch exit";
        text = "󰍃 Logout";
        keybind = "e";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "󰐥 Shutdown";
        keybind = "s";
      }
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "󰏤 Suspend";
        keybind = "u";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "󰜉 Reboot";
        keybind = "r";
      }
    ];

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        background-image: none;
        transition: all 0.25s cubic-bezier(.25, .8, .25, 1);
      }

      window {
        background-color: rgba(26, 27, 38, 0.8); /* Matches Tokyo Night / Kitty translucent theme */
      }

      button {
        color: #a9b1d6;
        background-color: rgba(30, 32, 48, 0.6);
        border: 2px solid rgba(0, 226, 199, 0);
        border-radius: 14px;
        margin: 20px;
        font-size: 20px; /* High visibility scaling font */
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25);
      }

      /* Seamlessly transition text AND glyph colors simultaneously */
      button:hover {
        background-color: rgba(0, 226, 199, 0.08);
        border: 2px solid #00E2C7;
        color: #00E2C7;
        box-shadow: 0 0 15px rgba(0, 226, 199, 0.3);
      }
    '';
  };
}
