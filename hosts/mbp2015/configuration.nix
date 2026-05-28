{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "mbp2015";

  time.timeZone = "Africa/Nairobi";

  i18n.defaultLocale = "en_US.UTF-8";

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Bootloader
  # boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
 
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
  };

  # Intel graphics
  hardware.graphics.enable = true;
  # Force the kernel to use the native graphics backlight driver
  boot.kernelParams = [ "acpi_backlight=native" ];
  # Optional: Fix permission issues if brightnessctl complains
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="backlight", KERNEL=="intel_backlight", MODE="0666"
  '';

  # Ensure the kernel loads all available hardware firmware
  hardware.enableAllFirmware = true;

  # Broadcom WiFi
  hardware.enableRedistributableFirmware = true;

  boot.initrd.kernelModules = [
    # "wl"
  ];

  boot.extraModulePackages = [ ];

  networking.networkmanager.enable = true;

  # Audio
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };

  security.rtkit.enable = true;


  # X11
  services.xserver.enable = true;


  # i3
  services.xserver.windowManager.i3.enable = true;

  # Hyprland
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # DNS Caching & Adblocking via Blocky
  services.blocky = {
    enable = true;
    settings = {
      ports.dns = 53; 
      upstreams.groups.default = [
        "https://one.one.one.one/dns-query" 
      ];
      bootstrapDns = {
        upstream = "https://one.one.one.one/dns-query";
        ips = [ "1.1.1.1" "1.0.0.1" ];
      };
      blocking = {
        blackLists = {
          ads = ["https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts"];
          adult = ["https://blocklistproject.github.io/Lists/porn.txt"];
        };
        clientGroupsBlock = {
          default = [ "ads" ];
          kids-ipad = ["ads" "adult"];
        };
      };
      caching = {
        minTime = "5m";
        maxTime = "30m";
        prefetching = true;
      };
    };
  };

  # OLD Display Manager (Greetd + TUI Greet) - Commented Out
  # services.greetd = {
  #   enable = true;
  #   settings.default_session = {
  #     command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd 'uwsm start hyprland-session.desktop'";
  #     user = "greeter";
  #   };
  # };

  # NEW Display Manager (Greetd + ReGreet)
  # ReGreet needs to run inside a compositor to show up; we use cage here as a minimal Wayland kiosk.
  # NEW Display Manager (Greetd + ReGreet)
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.dbus}/bin/dbus-run-session ${pkgs.cage}/bin/cage -s -d -- ${pkgs.regreet}/bin/regreet";
        user = "greeter";
      };
    };
  };
  # ReGreet Configuration (Themes, Fonts, and Session commands)
  programs.regreet = {
    enable = true;
    
    settings = {
      apps = {
        menu = [
          {
            name = "Hyprland";
            cmd = "uwsm start hyprland-session.desktop";
          }
        ];
      };

      background = {
        path = "${pkgs.nixos-artwork.wallpapers.nineish-catppuccin-macchiato.gnomeFilePath}";
        fit = "Cover";
      };

      GTK = {
        # Force these properties to bypass the upstream default definitions
        theme_name = pkgs.lib.mkForce "Catppuccin-Macchiato-Standard-Blue-Dark";
        icon_theme_name = pkgs.lib.mkForce "Papirus-Dark";
        cursor_theme_name = pkgs.lib.mkForce "Catppuccin-Macchiato-Mauve-Cursors";
      };
    };

    font = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
  };

  # Unfree packages toggle
  nixpkgs.config.allowUnfree = true;

  # Java Environment
  programs.java = {
    enable = true;
    package = pkgs.jdk17; 
  };

  # Polkit
  security.polkit.enable = true;

  # Portal support
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-hyprland
    ];
  };

  # Allow Mounting of Drives in thunar
  # Enable storage layer and virtual file system backends
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # Allow udisks2 to mount things cleanly under /media/ or /run/media/
  services.udisks2.mountOnMedia = true; 

  # Ensure you have the Polkit agent installed for access permissions
  # environment.systemPackages = with pkgs; [
  #    polkit_gnome
  #    xfce.thunar-volman
  #    protontricks # Crucial for Windows app configurations under Linux
  # ];
 
  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Touchpad tweaks
  services.libinput = {
    enable = true;
    touchpad = {
      naturalScrolling = true;
      tapping = true;
      disableWhileTyping = true;
    };
  };

  # Stable power draw for Intel MacBooks
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      INTEL_GPU_MIN_FREQ_ON_AC = 0;
      INTEL_GPU_MIN_FREQ_ON_BAT = 0;
      INTEL_GPU_MAX_FREQ_ON_AC = 1000;
      INTEL_GPU_MAX_FREQ_ON_BAT = 700;
    };
  };

  # Enable Flatpaks
  services.flatpak.enable = true;

  # location provider
  location.provider = "geoclue2";

  # c light for auto brightness
  services.clight.enable = true;


  # Enable Fish Shell
  programs.fish.enable = true;

  users.users.user = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  # Global Packages (including VSCode & Java build tools)
  environment.systemPackages = with pkgs; [
    # Mounting stuff
    polkit_gnome
    thunar-volman
    thunar
    protontricks # Crucial for Windows app configurations under Linux


    git
    glib
    gtk3
    adwaita-icon-theme
    papirus-icon-theme
    tree-sitter
    brightnessctl
    gcc
    gnumake
    python3
    wget
    curl
    vim
    kitty
    alacritty
    firefox
    pavucontrol
    mpv
    feh
    zathura
    networkmanagerapplet
    waybar
    rofi
    dunst
    feh
    unzip
    zip
    wl-clipboard
    grim
    slurp
    playerctl
    fastfetch
    nix-output-monitor
    
    # Required background compositor for drawing ReGreet
    cage

    # Dev packages added from your configuration snippet:
    vscode-fhs
    maven
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];

  # Automatic Garbage Collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Automatic Store Optimization
  # This detects duplicate files in the store and replaces them with hard links,
  # saving an incredible amount of space without changing functionality.
  nix.settings.auto-optimise-store = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  system.stateVersion = "25.11";
}
