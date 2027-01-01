{
  nixos = {
    programs.gamemode.enable = true;
    users.users.marci.extraGroups = ["gamemode"];
  };
}
