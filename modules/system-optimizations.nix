{
  nixos = {
    nix = {
      settings.auto-optimise-store = true;
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 15d";
      };
    };

    zramSwap.enable = true;
    services.earlyoom.enable = true;
    fileSystems."/".options = ["noatime"]; # Stop writting the access time of files to extend disk health
  };
}
