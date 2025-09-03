{ config, ... }:

let
  userName = "arsenio";
  hmConfig = config.home-manager.users.${userName};
  configDirectory = "${hmConfig.home.homeDirectory}/nix-config";
in {
  imports = [ ./hardware-configuration.nix ./hardware.nix ];

  config = {
    _custom.globals.userName = userName;
    _custom.globals.homeDirectory = "/home/${userName}";
    _custom.globals.configDirectory = configDirectory;
    _custom.globals.preferDark = true;

    # core
    _custom.programs.core-utils-extra-linux.enable = true;
    _custom.programs.core-utils-linux.enable = true;
    _custom.programs.nix-direnv.enable = true;

    _custom.programs.others-linux.enable = true;

    # cli
    _custom.programs.core-utils-extra.enable = true;
    _custom.programs.core-utils.enable = true;
    _custom.programs.dircolors.enable = true;
    _custom.programs.git.enable = true;
    #_custom.programs.git.enableUser = true;
    #_custom.programs.lazygit.enable = true;
    _custom.programs.zsh.enable = true;
    # tmux and kitty still use zsh
    _custom.programs.zsh.isDefault = false;
    
    # dev
    #_custom.programs.lang-c.enable = true;
    #_custom.programs.lang-go.enable = true;
    #_custom.programs.lang-lua.enable = true;
    _custom.programs.lang-nix.enable = true;
    _custom.programs.lang-python.enable = true;
    #_custom.programs.lang-qt.enable = true;
    #_custom.programs.lang-ruby.enable = true;
    #_custom.programs.lang-rust.enable = true;
    _custom.programs.lang-web.enable = true;
    _custom.programs.tools.enable = true;
    
    # gui
    _custom.programs.discord.enable = true;
    _custom.programs.firefox.enable = true;
    #_custom.programs.kitty.enable = true;
    _custom.programs.mpv.enable = true;
    _custom.programs.vscode.enable = true;
    
    # tui
    _custom.programs.less.enable = true;
    _custom.programs.tmux.enable = true;
    _custom.programs.tmux.systemdEnable = true;
    
    _custom.services.docker.enable = true;
    _custom.services.flatpak.enable = false;

    _custom.system.apple.enable = false;
    _custom.system.windows.enable = true;
    _custom.system.windows.enableSamba = false;
    
    _custom.security.gnome-keyring.enable = true;
    _custom.security.kwallet.enable = false;
    
    # Setup keyboard
    services.xserver.xkb = {
      layout = "us,ru";
      variant = "";
      # model = "pc104";
      # variant = "altgr-intl";
      # options = "compose:ralt";
      # xkbOptions = "grp:win_space_toggle";
    };

    time.timeZone = "Asia/Bangkok";

    virtualisation.vmware.guest = {
      enable = true;
      # x11 = true;
    };
  
    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "25.05"; # Did you read the comment?

    # This value determines the Home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new Home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update Home Manager without changing this value. See
    # the Home Manager release notes for a list of state version
    home-manager.users.${userName}.home.stateVersion = "25.05";
  };
}
