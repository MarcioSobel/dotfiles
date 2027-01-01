{
  hm = {
    inputs,
    config,
    ...
  }: let
    # the only monitor marked primary on desktop; see hosts/desktop/configuration.nix
    primaryMonitor = "HDMI-A-1";
  in {
    imports = [inputs.noctalia.homeModules.default];

    nix.settings = {
      extra-substituters = ["https://noctalia.cachix.org"];
      extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };

    programs.noctalia = {
      enable = true;

      settings = {
        audio.enable_overdrive = true;

        bar = {
          order = ["main"];

          main = {
            enabled = true;
            start = ["control-center" "workspaces"];
            center = ["clock"];
            end = [
              "media"
              "tray"
              "notifications"
              "clipboard"
              "network"
              "bluetooth"
              "volume"
              "brightness"
              "battery"
              "session"
            ];
            margin_ends = 0;
            padding = 10;
            position = "right";
            widget_spacing = 12;
          };
        };

        location.auto_locate = true;

        lockscreen.blurred_desktop = true;

        nightlight = {
          enabled = true;
          temperature_night = 5000;
        };

        notification = {
          background_opacity = 1.0;
          monitors = [primaryMonitor];
          position = "bottom_right";
        };

        osd = {
          background_opacity = 1.0;
          monitors = [primaryMonitor];
          position = "bottom_center";
        };

        shell = {
          app_icon_color = "on_surface_variant";
          avatar_path = "${config.home.homeDirectory}/.face";
          clipboard_image_action_command = "pinta {path}";
          niri_overview_type_to_launch_enabled = true;
          password_style = "random";
          polkit_agent = true;

          animation.speed = 1.25;

          launcher.categories = false;

          panel = {
            borders = false;
            open_near_click_clipboard = true;
            open_near_click_control_center = true;
            open_near_click_session = true;
            session_position = "center";
          };

          screen_corners = {
            enabled = true;
            size = 12;
          };

          session.actions = [
            {
              action = "lock";
              countdown_seconds = 0.0;
              enabled = true;
              variant = "default";
            }
            {
              action = "logout";
              countdown_seconds = 0.0;
              enabled = true;
              variant = "default";
            }
            {
              action = "lock_and_suspend";
              countdown_seconds = 0.0;
              enabled = false;
              variant = "default";
            }
            {
              action = "reboot";
              countdown_seconds = 0.0;
              enabled = true;
              variant = "default";
            }
            {
              action = "shutdown";
              countdown_seconds = 0.0;
              enabled = true;
              variant = "destructive";
            }
          ];

          shadow = {
            alpha = 0.3;
            direction = "center";
          };
        };

        wallpaper.transition = ["disc" "honeycomb" "stripes"];

        widget = {
          "control-center" = {
            enabled = true;
            glyph = "heart";
          };

          workspaces = {
            display = "none";
            empty_color = "outline";
            enabled = true;
          };

          launcher.enabled = true;
          media.enabled = true;
          session.enabled = true;
          tray.enabled = true;

          volume.show_label = false;
          brightness.show_label = false;
        };
      };
    };
  };
}
