{
  hm = {pkgs, ...}: {
    home.packages = [pkgs.wl-clipboard];
    home.shellAliases.nv = "neovide";

    programs.neovide = {
      enable = true;
    };
  };
}
