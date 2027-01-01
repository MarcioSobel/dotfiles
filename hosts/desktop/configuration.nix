{
  use,
  pkgs,
  ...
}: {
  imports =
    [./hardware.nix]
    ++ use [
      "base"
      "fonts"
      "stylix"
      "xdg"
      "flatpak"

      "niri"
      "noctalia"

      "lsd"

      "kitty"
      "fish"
      "direnv"
      "git"
      "lazygit"
      "zellij"
      "docker"
      "neovide"
      "nvim"
      "zed"
      "tailscale"

      "garbage-collection"
      "store"
      "performance"

      "gamemode"
      "heroic"
      "steam"
      "minecraft"
      "roblox"

      "davinci-resolve"
      "obs"
      "opentabletdriver"

      "zen-browser"
      "fastfetch"
      "cava"
      "btop"
      "yazi"
      "vial"
      "tidal"
      "obsidian"
      "discord"
      "telegram"
      "proton-vpn"
    ];

  networking.hostName = "desktop";

  environment.systemPackages = with pkgs; [
    helix
    neovim
  ];

  home-manager.users.marci = {
    home.packages = with pkgs; [
      playerctl
      unzip
      unrar
      pass

      dragon-drop
      mpv
      nautilus
      pinta

      # rust alternatives to unix programs
      bat
      fzf
      ripgrep
      fd
    ];

    programs.niri.settings = {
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

    programs.git.signing = {
      format = "ssh";
      key = "/home/marci/.ssh/id_signing";
      signByDefault = true;
    };

    programs.ssh = {
      enable = true;
      settings = {
        "homelab" = {
          HostName = "homelab";
          Port = 2173;
          User = "marci";
        };
      };
      extraConfig = ''
        Host homelab
          HostName homelab 
          Port 2173
          User marci
      '';
    };
  };
}
