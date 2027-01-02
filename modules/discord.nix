{
  hm = {inputs, ...}: {
    imports = [inputs.nixcord.homeModules.nixcord];

    programs.nixcord = {
      enable = true;
      discord.electron = {
        enable = false;
        clientMod = "vencord";
        krisp.enable = true;
      };

      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };

      config = {
        themeLinks = [
          "https://raw.githubusercontent.com/KrstlSkll69/vc-snippets/main/OtherStuff/Maxwell.css"
        ];
        plugins = {
          alwaysTrust.enable = true;
          anonymiseFileNames.enable = true;
          blurNsfw.enable = true;
          clearUrls.enable = true;
          copyEmojiMarkdown.enable = true;
          crashHandler.enable = true;
          fakeNitro.enable = true;
          fixSpotifyEmbeds.enable = true;
          gifPaste.enable = true;
          mentionAvatars.enable = true;
          messageLinkEmbeds.enable = true;
          noF1.enable = true;
          openInApp.enable = true;
          petpet.enable = true;
          pictureInPicture.enable = true;
          pinDms.enable = true;
          spotifyCrack.enable = true;
          typingTweaks.enable = true;
          validReply.enable = true;
          validUser.enable = true;
          voiceDownload.enable = true;
          volumeBooster.enable = true;
          whoReacted.enable = true;
        };

        plugins.sunbird = {
          anonymise-file-names.enable = true;
          blur-nsfw.enable = true;
          clear-urls.enable = true;
          fakenitro.enable = true;
          gif-paste.enable = true;
          no-f1.enable = true;
          pin-dms.enable = true;
          spotify-tweaks = {
            enable = true;
            freeListenAlong = true;
          };
          valid-user.enable = true;
          who-reacted.enable = true;
        };
      };
    };
  };
}
