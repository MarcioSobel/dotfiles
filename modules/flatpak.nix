{
  nixos = {inputs, ...}: {
    imports = [inputs.nix-flatpak.nixosModules.nix-flatpak];
    services.flatpak = {
      enable = true;
      uninstallUnmanaged = true;
    };
  };
}
