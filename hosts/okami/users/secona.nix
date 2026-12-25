{ pkgs, ... }:
{
  users.users.secona = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "secona";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "wireshark"
      "dialout"
      "libvirtd"
      "kvm"
    ];
  };

  home-manager.users.secona = {
    imports = [ ./../../../modules/home ];

    programs.home-manager.enable = true;

    xdg.mimeApps.enable = true;

    home = {
      username = "secona";
      homeDirectory = "/home/secona";
      stateVersion = "24.05";

      shellAliases = {
        l = "ls -al";
        ll = "ls -al";
        la = "ls -a";
      };
    };

    desktop = {
      wms = {
      };

      ui = {
        gtk.enable = true;
        catppuccin.enable = true;
      };

      files = {
        luciole.enable = true;
      };

      terminals = {
        kitty.enable = true;
      };

      browsers = {
        firefox.enable = true;
        google-chrome.enable = true;
      };

      socials = {
        chatgpt.enable = true;
        discord.enable = true;
        # zoom-us.enable = true;
      };

      docs = {
        libreoffice.enable = true;
        # xournalpp.enable = true;
        zathura.enable = true;
      };

      media = {
        vlc.enable = true;
        obs-studio.enable = true;
        spotify.enable = true;
        # loupe.enable = true;
      };

      games = {
        kpat.enable = true;
        # minecraft.enable = true;
      };

      misc = {
        # pinta.enable = true;
      };
    };

    cli = {
      shells = {
        fish.enable = true;
        # zsh.enable = true;
      };

      monitoring = {
        btop.enable = true;
      };

      tools = {
        bat.enable = true;
        carapace.enable = true;
        delta.enable = true;
        eza.enable = true;
        starship.enable = true;
        tmux.enable = true;
        yazi.enable = true;
        zoxide.enable = true;
      };
    };

    dev = {
      editors = {
        nvim.enable = true;
        idea-ultimate.enable = false;
        zed-editor.enable = true;
      };

      tools = {
        devenv.enable = true;
        gh.enable = true;
        lazygit.enable = true;
        codex.enable = true;
        pi.enable = true;
        zeal.enable = true;
      };

      vcs =
        let
          userName = "Vito Secona";
          userEmail = "secona00@gmail.com";
        in
        {
          git = {
            enable = true;
            inherit userName userEmail;
          };

          jujutsu = {
            enable = true;
            inherit userName userEmail;
          };
        };
    };
  };
}
