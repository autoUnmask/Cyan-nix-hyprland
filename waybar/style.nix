''
@define-color base   rgba(30, 30, 46, 0.4);  /* Deep transparent background */
@define-color text   #cdd6f4;
@define-color accent #00ffa5;                /* Cyan/Green glow */
@define-color hover  rgba(0, 255, 165, 0.2); /* Soft accent background for hover */

* {
    font-family: "JetBrainsMono Nerd Font", "Font Awesome 6 Free";
    font-size: 14px;
    font-weight: bold;
    border: none;
    border-radius: 12px;
    min-height: 0;
}

window#waybar {
    background: transparent;
}

.modules-left,
.modules-center,
.modules-right {
    background-color: @base;
    border-radius: 16px;
    padding: 2px 8px;
    box-shadow: none;
}

#workspaces button {
    padding: 0 8px;
    color: @text;
    transition: all 0.3s cubic-bezier(.25, .8, .25, 1);
}

#workspaces button:hover {
    background: @hover;
    color: @accent;
   box-shadow: none;
}

#workspaces button.active {
    color: @accent;
    text-shadow: 0 0 5px @accent;
}

#cava, #clock, #custom-weather, #pulseaudio, #network, #battery {
    padding: 0 12px;
    color: @text;
    margin: 4px 0;
}

/* Flashy audio visualizer accent */
#cava {
    color: @accent;
}

/* Interactive modules get hover states */
#custom-weather:hover, #pulseaudio:hover, #network:hover, #battery:hover {
    background-color: @hover;
    color: @accent;
    transition: all 0.3s cubic-bezier(.25, .8, .25, 1);
}

/* Power Button Specific Styling */
#custom-power {
    color: @text;
    background-color: transparent;
    padding: 0 14px;
    margin: 4px 0 4px 4px;
    border-radius: 12px;
    transition: all 0.3s ease-in-out;
}

#custom-power:hover {
    background-color: rgba(255, 50, 50, 0.4);
    color: #ff3333;
    box-shadow: none;
}


/* --- Windows 11 Battery Coloring --- */

/* Normal state uses the default @text color. 
   When charging, let's use your neon accent color. */
#battery.charging, #battery.plugged {
    color: @accent;
}

/* 20% - Yellow warning state (only applies when discharging) */
#battery.warning:not(.charging) {
    color: #ffcc00; /* Windows-like yellow */
    text-shadow: 0 0 5px rgba(255, 204, 0, 0.4); 
}

/* 10% - Red critical state with a smooth pulsing animation */
#battery.critical:not(.charging) {
    color: #ff3333; /* Windows-like red */
    text-shadow: 0 0 5px rgba(255, 51, 51, 0.6);
    animation-name: battery-blink;
    animation-duration: 1.5s;
    animation-timing-function: ease-in-out;
    animation-iteration-count: infinite;
    animation-direction: alternate;
}

/* Keyframes for the critical battery pulse */
@keyframes battery-blink {
    to {
        color: @text;
        text-shadow: none;
    }
}
''
