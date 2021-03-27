{ config, pkgs, ... }:

let
  localPkgs = import ./packages { pkgs = pkgs; };
  isHidpi = config._isHidpi;
in
{
  imports = [
    ./modules/lightdm-webkit2-greeter
    ./mixins/eww
    ./mixins/bspwm
    ./common.nix
  ];

  config = {
    _displayServer = "xorg";

    # Setup DE bspwm and sxhkdrc
    environment.etc = {
      "notification.flac" = {
        source = ./assets/notification.flac;
        mode = "0755";
      };

      "fix_caps_lock_delay.sh" = {
        source = ./scripts/fix_caps_lock_delay.sh;
        mode = "0755";
      };
      "play_notification.sh" = {
        text = ''
          #! ${pkgs.bash}/bin/bash
          ${pkgs.pulseaudio}/bin/paplay /etc/notification.flac
        '';
        mode = "0755";
      };

      "powermenu.sh" = {
        source = ./scripts/powermenu.sh;
        mode = "0755";
      };
      "powermenu.rasi" = {
        source = ./dotfiles/powermenu.rasi;
        mode = "0755";
      };
    };
    services.xserver = {
      enable = true;
      exportConfiguration = true;
      desktopManager = {
        xterm.enable = false;
      };
      displayManager = {
        sddm = {
          enable = false;
          enableHidpi = false;
          theme = "sugar-dark";
          extraConfig = ''
            [X11]
            ServerArguments=-dpi 144
          '';
        };
        lightdm = {
          enable = true;
          background = ./assets/wallpaper.jpg;
          greeters.webkit2 = {
            enable = true;
            detectThemeErrors = false;
            debugMode = true;
            # webkitTheme = fetchTarball {
            #   url = "https://github.com/NoiSek/Aether/archive/v2.2.2.tar.gz";
            #   sha256 = "1mcfxmniybksw0xkaih15az6jnl4v7s3rqnkli4lmmmk8yr4385z";
            # };
            # webkitTheme = fetchTarball {
            #   url = "https://github.com/Litarvan/lightdm-webkit-theme-litarvan/releases/download/v3.0.0/lightdm-webkit-theme-litarvan-3.0.0.tar.gz";
            #   sha256 = "0q0r040vxg1nl51wb3z3r0pl7ymhyhp1lbn2ggg7v3pa563m4rrv";
            # };
            webkitTheme = pkgs.fetchzip {
              stripRoot = false;
              url = "https://github.com/manilarome/lightdm-webkit2-theme-glorious/releases/download/v2.0.5/lightdm-webkit2-theme-glorious-2.0.5.tar.gz";
              sha256 = "1y2jln72dabhzisrdb7fi0rkqv54paa8h9q0r8h7g9050ahp9bsf";
            };
          };
          greeters.gtk = {
            enable = true;
            cursorTheme.name = "capitaine-cursors";
            cursorTheme.package = pkgs.capitaine-cursors;
            cursorTheme.size = if isHidpi then 40 else 16;
            iconTheme.name = "WhiteSur-dark";
            iconTheme.package = localPkgs.whitesur-dark-icons;
            theme.name = "WhiteSur-dark";
            theme.package = localPkgs.whitesur-dark-theme;
            extraConfig = ''
              font-name=Roboto 9
            '';
            indicators = [
              "~host"
              "~spacer"
              "~clock"
              "~spacer"
              "~session"
              "~language"
              "~a11y"
              "~power"
            ];
          };
        };
      };
    };

    # Hide cursor automatically
    services.unclutter.enable = true;

    # Hide cursor when typing
    services.xbanish.enable = true;
    services.xbanish.arguments = "-i shift -i control -i super -i alt -i space";

    # Add wifi tray
    programs.nm-applet.enable = true;
  };
}
