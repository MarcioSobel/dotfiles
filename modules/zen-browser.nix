{
  hm = {
    pkgs,
    inputs,
    ...
  }: let
    zen-browser = inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta;

    mkExtensionSettings = builtins.mapAttrs (_: pluginId: {
      install_url = "https://addons.mozilla.org/firefox/downloads/latest/${pluginId}/latest.xpi";
      installation_mode = "force_installed";
    });

    # use schema `{ <extension-ID> = <extension-name> }`
    extensions = mkExtensionSettings {
      "addon@darkreader.org" = "darkreader";
      "78272b6fa58f4a1abaac99321d503a20@proton.me" = "proton-pass";
      "uBlock0@raymondhill.net" = "ublock-origin";
      "myallychou@gmail.com" = "youtube-recommended-videos"; # Unhook
      "clipper@obsidian.md" = "web-clipper-obsidian";
    };

    zenIcon = name: "chrome://browser/skin/zen-icons/selectable/${name}.svg";
  in {
    imports = [inputs.zen-browser.homeModules.beta];
    stylix.targets.zen-browser.profileNames = ["marci"];

    programs.zen-browser = {
      enable = true;

      setAsDefaultBrowser = true;

      profiles.marci = rec {
        mods = let
          zenMods = {
            betterUnloadedTabs = "f7c71d9a-bce2-420f-ae44-a64bd92975ab";
            floatingStatusBar = "906c6915-5677-48ff-9bfc-096a02a72379";
            cleanedURLBar = "a5f6a231-e3c8-4ce8-8a8e-3e93efd6adec";
            noHighlightSplit = "f50841b2-5e4a-4534-985d-b7f7b96088c2";
          };
        in [
          zenMods.betterUnloadedTabs
          zenMods.cleanedURLBar
          zenMods.floatingStatusBar
          zenMods.noHighlightSplit
        ];

        settings = {
          "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;
          "browser.tabs.hoverPreview.enabled" = true;

          "zen.urlbar.behavior" = "float";
          "zen.workspaces.separate-essentials" = false;
          "zen.tabs.vertical.right-side" = true;
          "zen.welcome-screen.seen" = true;
        };

        containersForce = true;
        containers = {
          personal = {
            color = "blue";
            icon = "circle";
            id = 1;
          };
          work = {
            color = "orange";
            icon = "circle";
            id = 2;
          };
        };

        spacesForce = true;
        spaces = {
          personal = {
            name = "euu :3";
            position = 1000;
            icon = zenIcon "heart";
            container = containers.personal.id;

            pins = {
              "Proton Pass" = {
                url = "https://pass.proton.me/";
                position = 201;
              };
              "Proton Mail" = {
                url = "https://mail.proton.me/";
                position = 202;
              };
              "Ente Auth" = {
                url = "https://auth.ente.io/auth";
                position = 203;
              };
              "WhatsApp" = {
                url = "https://web.whatsapp.com/";
                position = 204;
              };
            };
          };
        };

        pinsForce = true;
        pins = {
          "TIDAL" = {
            url = "https://tidal.com/";
            isEssential = true;
            container = containers.personal.id;
            position = 100;
          };
        };
      };

      policies = {
        DisablePocket = true;
        DisableTelemetry = true;
        NoDefaultBookmarks = true;
        DontCheckDefaultBrowser = true;
        OfferToSaveLogins = false;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        AutofillCreditCartEnabled = false;
        AutofillAddressEnabled = true;
        ExtensionSettings = extensions;
        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };
      };
    };

    xdg.mimeApps = let
      value = zen-browser.meta.desktopFileName;
      associations = builtins.listToAttrs (map (name: {inherit name value;}) [
        "application/x-extension-shtml"
        "application/x-extension-xhtml"
        "application/x-extension-html"
        "application/x-extension-xht"
        "application/x-extension-htm"
        "x-scheme-handler/unknown"
        "x-scheme-handler/mailto"
        "x-scheme-handler/chrome"
        "x-scheme-handler/about"
        "x-scheme-handler/https"
        "x-scheme-handler/http"
        "application/xhtml+xml"
        "application/json"
        "text/plain"
        "text/html"
      ]);
    in {
      associations.added = associations;
      defaultApplications = associations;
    };
  };
}
