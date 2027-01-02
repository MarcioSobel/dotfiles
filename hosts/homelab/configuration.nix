{
  pkgs,
  config,
  use,
  ...
}: {
  imports =
    [./hardware.nix]
    ++ use [
      "system-optimizations"
      "base"
      "sops"
    ];

  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    secrets = {
      syncthing_password.owner = "syncthing";
      cloudflared = {};
    };
  };

  networking = {
    hostName = "homelab";
    wireless.enable = true; # Enables wireless support via wpa_supplicant.
    networkmanager.enable = true;
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "br-abnt2";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users = {
    marci = {
      isNormalUser = true;
      description = "marci";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
      ];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFAr1hajADSSDOIRzzPzSKsfghlMQBETs0yvDB8Q8txt blog"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEmnyzrQANCr73+PwpG4SwnXE49UGGqVBXwp/Ka7DgtZ portfolio"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPkp/mkWoS6BofYvFYzpylHeyXbUaZQP1cylHNJJf61c petfinder api"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAFEFtVOqdiz9hlh8/OIp8w7Hezjm034hVo2+DMn6+3m petfinder"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBY6g49CgdVn20WJoBDl+sZPeu7+2AiRWCNPNQgHB3Wr cardapio"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO445x5JIzkfug4aypEFK0b72pjj7JCZF/HBkQx0cToN personal-finance"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJZFjKtTv3zqRlpgIS5rgC6OygSP2UdKvXk9ReFAlcfn desktop"
      ];
      packages = with pkgs; [
        btop
        cloudflared
        yazi
      ];
    };

    goog = {
      isNormalUser = true;
      description = "goog";
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPJCN6f2lQkw1S0x4+WXmO+7B0CLuuw3vaai+QJK5xOm minze@den" # inferencia-classica
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBqmCVmeG3ZLk4hx9d4FmnmZO6zH8Imz8L6Yk3vkwfrn minze@den" # qualidade-oculta
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM02s3V9QJyzg6rtCUAFQoMseHpXT2sCQavfrZ2ZzKg+ site_pessoal_no_mar"
      ];
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    helix
    rclone
    kitty.terminfo
  ];

  environment.sessionVariables = {
    EDITOR = "nvim";
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    ports = [2173];
    openFirewall = false;
    settings = {
      PasswordAuthentication = true; # eventually change this to `false`
      PermitRootLogin = "no";
      AllowUsers = [
        "marci"
        "goog"
      ];
    };
  };

  # Enable Tailscale daemon.
  services.tailscale.enable = true;
  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [2173];

  # Enable the cloudflared tunnel daemon.
  services.cloudflared = {
    enable = true;
    tunnels = {
      "49d4ca53-acfe-4296-8c2e-f041929d99b8" = {
        credentialsFile = config.sops.secrets.cloudflared.path;
        default = "http_status:404";
        ingress = {
          # marci
          "blog.marciosobel.dev" = "http://localhost:80";
          "syncthing.marciosobel.dev" = "http://localhost:8384";
          "marciosobel.dev" = "http://localhost:80";
          "cardapio.marciosobel.dev" = "http://localhost:80";
          "personal-finance.marciosobel.dev" = "http://localhost:80";

          # goog
          "garone.me" = "http://localhost:80";
          "stats.garone.me" = "http://localhost:80";
          "qualidade-oculta.com" = "http://localhost:80";
        };
      };
    };
  };

  # Enable the Caddy service.
  services.caddy = {
    enable = true;
    virtualHosts = {
      # marci
      "http://blog.marciosobel.dev".extraConfig = ''
          root * /www/marci/blog
        	encode gzip zstd
        	try_files {path} {path}/
        	handle_errors {
        	  rewrite * /404.html
        	  file_server
        	}
        	file_server
      '';
      "http://marciosobel.dev".extraConfig = ''
                root * /www/marci/portfolio
        	encode gzip zstd
        	try_files {path} {path}/
        	handle_errors {
        	  rewrite * /404.html
        	  file_server
        	}
        	file_server
      '';
      "http://personal-finance.marciosobel.dev".extraConfig = "reverse_proxy localhost:3120";

      # goog
      "http://stats.garone.me".extraConfig = ''
        	encode gzip zstd

        	redir /inferencia-classica /inferencia-classica/

        	handle_path /inferencia-classica* {
        	  root * /www/goog/anotacoes-inferencia
        	  file_server
        	}
        	file_server
      '';
      "http://qualidade-oculta.com".extraConfig = ''
        	encode gzip zstd
        	root * /www/goog/qualidade-oculta
        	try_files {path} {path}/
        	handle_errors {
        	  rewrite * /404.html
        	  file_server
        	}
        	file_server
      '';
      "http://garone.me".extraConfig = ''
        	encode gzip zstd
        	root * /www/goog/site
        	try_files {path} {path}/
        	handle_errors {
        	  rewrite * /404.html
        	  file_server
        	}
        	file_server
      '';
    };
  };

  # Enable the Syncthing service.
  services.syncthing = {
    enable = true;
    guiAddress = "0.0.0.0:8384";
    guiPasswordFile = config.sops.secrets.syncthing_password.path;
    settings = {
      devices = {
        # marci
        marci-desktop.id = "KEG6QNN-NRV5SZD-66WRSGS-XTEJCCD-ZAGGH67-O6N2FVF-J36UDBP-GWOSVAK";
        marci-mobile.id = "6D2LLWF-JQCMNDA-H2TT2QN-JIZTQSP-EZEXEDY-JAXUYS4-KS7MHXI-LSPMSAF";
        marci-tablet.id = "LUR333P-2XY5GA5-WAOGN7B-43AVP3B-KDSHRH7-XD4GDGV-4RXIX4L-FFH3IQH";

        # goog
        goog-desktop.id = "DRCU3DQ-B22XOXD-F7JSGZF-JFWBVTN-3UMDSLA-4VCF57R-AN6NFBP-LPDX5QL";
        goog-laptop.id = "BRUUOOM-6UEKSPS-ICS4IO2-4KOUUNC-BBWKHVH-FBYS63U-LDDWALB-PJCL5QH";
        goog-mobile.id = "2E6H32Y-ZNAXXK2-MGQU2GL-EC7LYLO-W6TORZI-KZWLECD-Q64LB6D-HMTSRAK";
      };

      folders = {
        obsidian-marci = {
          path = "/syncthing/marci/obsidian-marci";
          devices = [
            "marci-desktop"
            "marci-mobile"
            "marci-tablet"
          ];
        };
        minzidian = {
          path = "/syncthing/goog/minzidian";
          devices = [
            "goog-desktop"
            "goog-laptop"
            "goog-mobile"
          ];
        };
      };

      options = {
        minHomeDiskFree = {
          unit = "%";
          value = 20;
        };
        urAccepted = -1;
        relaysEnabled = true;
      };
      gui = {
        user = "marci";
        theme = "black";
      };
    };
  };

  # Disable poweroff when closing the lid.
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  # Enable docker.
  virtualisation.docker.enable = true;

  # Automatically login *once* on boot. Useful when
  # running reboot commands.
  # services.getty = {
  #   autologinUser = "marci";
  #   autologinOnce = true;
  # };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
