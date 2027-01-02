{
  hm = {
    home.shellAliases = {
      z = "zellij";
      za = "zellij attach --create";
    };

    programs.zellij = {
      enable = true;
      settings = {
        pane_frames = false;
        show_startup_tips = false;
        simplified_ui = true;
        default_shell = "fish";
      };
    };
  };
}
