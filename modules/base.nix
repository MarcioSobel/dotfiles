{
  nixos = {
    inputs,
    pkgs,
    ...
  }: {
    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    nixpkgs.config.allowUnfree = true;

    time.timeZone = "America/Recife";

    programs.gnupg.agent.enable = true;

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "pt_BR.UTF-8";
      LC_IDENTIFICATION = "pt_BR.UTF-8";
      LC_MEASUREMENT = "pt_BR.UTF-8";
      LC_MONETARY = "pt_BR.UTF-8";
      LC_NAME = "pt_BR.UTF-8";
      LC_NUMERIC = "pt_BR.UTF-8";
      LC_PAPER = "pt_BR.UTF-8";
      LC_TELEPHONE = "pt_BR.UTF-8";
      LC_TIME = "pt_BR.UTF-8";
    };

    nix.settings.experimental-features = ["nix-command" "flakes"];

    users.users.marci = {
      isNormalUser = true;
      description = "marci";
      extraGroups = ["wheel" "networkmanager"];
      shell = pkgs.fish;
    };

    programs.fish.enable = true;

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = {inherit inputs;};
    };

    system.stateVersion = "25.11"; # Did you read the comment?
  };

  hm = {pkgs, ...}: {
    home.stateVersion = "25.11"; # Please read the comment before changing.

    home.packages = with pkgs; [
      ente-auth
      proton-pass
    ];
  };
}
