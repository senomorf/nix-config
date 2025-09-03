{ config, inputs, lib, pkgs, ... }:

{
  imports = [
    inputs.nixos-hardware.nixosModules.common-pc
    inputs.nixos-hardware.nixosModules.common-pc-ssd
    inputs.nixos-hardware.nixosModules.common-hidpi
    inputs.nixos-hardware.nixosModules.common-cpu-amd
    #inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
    #inputs.nixos-hardware.nixosModules.common-cpu-amd-zenpower
  ];

  config = {
    #environment.systemPackages = with pkgs; [
    #];
    #environment.sessionVariables = {
      # Vulkan reduces power usage
      # WLR_RENDERER = "vulkan";
    #};

    # Mesa 25.1.7
    # hardware.graphics = {
    #   package = pkgs.nixpkgs-unstable.mesa;
    #   extraPackages = with pkgs.nixpkgs-unstable; [
    #     # video acceleration libs
    #     libva
    #     libvdpau
    #   ];
    # };
    
    # high-resolution display
    # hardware.video.hidpi.enable = lib.mkDefault true;
    hardware.enableRedistributableFirmware = true;

    # services.ucodenix = {
    #   enable = true;
    #   # docs: https://github.com/e-tho/ucodenix?tab=readme-ov-file#usage
    #   cpuModelId = "auto";
    # };

    # NOTE: kernel 6.12.x gives me a lot of DRM issues
    # boot.kernelPackages = lib.mkForce pkgs.nixpkgs-unstable.linuxPackages_6_15;

    # boot.kernelParams = [
      # TODO: change to deep when on battery
      # "mem_sleep_default=deep"
    # ];
    
    # improve performance on SSDs
    boot.initrd.luks.devices."luks-e9a758dc-b8e8-4af1-b4b0-562a9f1412aa".bypassWorkqueues =
      true;

    # improve RAM usage
    zramSwap.enable = true;

    nix.settings.system-features = [ "gccarch-znver3" ];

    # console.font = "${pkgs.terminus_font}/share/consolefonts/ter-v32n.psf.gz";

    systemd.services."serial-getty@".enable = false;
  };
}
