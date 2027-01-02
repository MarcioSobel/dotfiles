{
  use,
  pkgs,
  ...
}: {
  home-manager.users.marci = import ./home.nix;
  users.users.marci = {
    isNormalUser = true;
    description = "marci";
    extraGroups = ["wheel" "networkmanager"];
    shell = pkgs.fish;
  };

  networking.hostName = "marci";

  environment = {
    sessionVariables.EDITOR = "nvim";
    systemPackages = with pkgs; [
      neovim
    ];
  };

  services = {
    # Automatically login *once* on boot.
    getty = {
      autologinUser = "marci";
      autologinOnce = true;
    };

    tailscale.enable = true;
  };

  sops.age.keyFile = "/home/marci/.config/sops/age/keys.txt";

  imports =
    [./hardware.nix]
    ++ use [
      "base"
      "fonts"
      "stylix"
      "xdg"
      "sops"
      "system-optimizations"

      "niri"
      "noctalia"

      "kitty"
      "fish"
      "direnv"
      "git"
      "zellij"
      "docker"
      "neovide"
      "nvim"
      "zed"
      "lsd"

      "gamemode"
      "steam"

      "davinci-resolve"
      "obs"
      "opentabletdriver"
      "zen-browser"
      "fastfetch"
      "cava"
      "btop"
      "yazi"
      "vial"
      "obsidian"
      "discord"
      "proton-vpn"
    ];

  system.stateVersion = "25.11"; # Did you read the comment?
}
