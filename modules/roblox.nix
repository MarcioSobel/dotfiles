{
  nixos = {use, ...}: {
    imports = use ["flatpak"];
    services.flatpak.packages = ["org.vinegarhq.Sober"];
  };
}
