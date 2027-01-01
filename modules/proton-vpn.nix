{
  nixos = {pkgs, ...}: {
    networking.networkmanager = {
      enable = true;
      plugins = [pkgs.python3Packages.proton-vpn-api-core]; # apparently this is needed
    };
  };

  hm = {pkgs, ...}: {
    home.packages = [pkgs.proton-vpn];
  };
}
