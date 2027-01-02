{
  pkgs,
  config,
  ...
}: {
  home.packages = with pkgs; [
    ente-auth
    proton-pass
    tidal-hifi
    telegram-desktop
    heroic
    prismlauncher
    protonplus

    dragon-drop
    mpv
    playerctl
    unzip
    unrar
    nautilus
    pinta

    # rust alternatives to unix programs
    bat
    fzf
    ripgrep
    fd
  ];

  programs = {
    lazygit.enable = true;
    niri.settings = {
      input.keyboard.xkb.layout = "us,br";
      outputs = {
        "DP-3" = {
          mode = {
            width = 1920;
            height = 1080;
            refresh = 164.996;
          };
          position = {
            x = -1920;
            y = 600;
          };
        };
        "HDMI-A-1" = {
          mode = {
            width = 2560;
            height = 1440;
            refresh = 99.965;
          };
          position = {
            x = 0;
            y = 0;
          };
          focus-at-startup = true;
        };
      };
    };

    git.signing = {
      format = "ssh";
      key = "/home/marci/.ssh/id_signing";
      signByDefault = true;
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "homelab" = {
          HostName = "homelab";
          Port = 2173;
          User = "marci";
        };
      };
    };
  };

  services.syncthing = {
    enable = true;
    overrideDevices = true;
    overrideFolders = true;
    settings = {
      devices.homelab.id = "5RQIVQG-E2NRJEB-YCSBR6A-JGPCGB5-OA3L7PR-SSUMHTG-JBBV4U6-65WVEAC";
      folders.obsidian-marci = {
        path = "${config.xdg.userDirs.documents}/obsidian/personal";
        devices = ["homelab"];
        ignorePatterns = [
          "/.obsidian/app.json"
          "/.obsidian/appearance.json"
          "/.obsidian/snippets/Stylix Config.css"
          "/.obsidian/workspace.json"
        ];
      };
      options.urAccepted = -1;
      gui.theme = "black";
    };
  };

  home.stateVersion = "25.11"; # Please read the comment before changing.
}
