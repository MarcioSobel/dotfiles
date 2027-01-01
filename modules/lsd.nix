{
  hm = {pkgs, ...}: {
    home.packages = [pkgs.lsd];

    home.shellAliases = {
      l = "lsd -1A --group-directories-first --color=always";
      ls = "lsd";
      la = "lsd -l --permission=octal";
      tree = "lsd --tree";
    };
  };
}
