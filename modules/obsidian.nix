{
  hm = {config, ...}: let
    vaultsPath = "${config.xdg.userDirs.documents}/obsidian";
  in {
    programs.obsidian = {
      enable = true;
      vaults."${vaultsPath}/personal".enable = true;
      defaultSettings = {
        app = {
          attachmentFolderPath = "attachments";
          newFileLocation = "current";
          alwaysUpdateLinks = true;
          spellcheck = false;
          trashOption = "local";
        };
        appearance = {
          nativeMenus = false;
          showRibbon = false;
        };
      };
    };
  };
}
