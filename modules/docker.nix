{
  nixos = {
    virtualisation.docker.enable = true;
    users.users.marci.extraGroups = ["docker"];
  };
}
