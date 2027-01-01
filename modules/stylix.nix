{
  nixos = {
    inputs,
    pkgs,
    ...
  }: let
    scheme = name: "${pkgs.base16-schemes}/share/themes/${name}.yaml";
  in {
    imports = [inputs.stylix.nixosModules.stylix];

    stylix = {
      enable = true;
      base16Scheme = scheme "rose-pine";
      polarity = "dark";

      icons = {
        enable = true;
        package = pkgs.adwaita-icon-theme;
        dark = "Adwaita";
        light = "Adwaita";
      };

      cursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 24;
      };

      fonts = {
        sizes.popups = 12;
        sansSerif = {
          package = pkgs.texlivePackages.nunito;
          name = "Nunito";
        };
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };
      };
    };
  };

  hm = {pkgs, ...}: {
    stylix = {
      enable = true;
      targets = {
        cava.rainbow.enable = true;
        kitty.opacity.override.terminal = 0.95;
        neovide.opacity.override.terminal = 0.95;
        obsidian.fonts.override.sizes.applications = 14;
        helix.opacity.override.terminal = 0;
        nvf.transparentBackground = true;
      };
    };
  };
}
