{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  imports = [
    ../presets/pc.nix
    ./hardware-configuration.nix
    ../../nixosModules/desktop
    ../../nixosModules/net
    ../../nixosModules/common
  ];

  has.javawrappers = true;

  networking.hostName = "raf-x570";

  has.gaming = true;
  has.openrgb = true;

  services.input-remapper.enable = true;

  services.lact.enable = true;

  services.ratbagd.enable = true;

  programs.corectrl.enable = true;

  is.sunshine-host = true;

  boot.kernelPackages =
    inputs.nix-cachyos-kernel.legacyPackages.x86_64-linux.linuxPackages-cachyos-latest-lto-x86_64-v3;
  boot.kernelParams = [
    "mitigations=off"
    "amdgpu.dcdebugmask=0x400"
  ];
  boot.initrd.kernelModules = [
    "amdgpu"
    "ntsync"
  ];
  services.scx-loader = {
    enable = true;
  };

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
      mesa.opencl
    ];
    enable32Bit = true;
  };

  hardware.amdgpu.overdrive = {
    enable = true;
    ppfeaturemask = "0xffffffff";
  };

  networking.networkmanager.enable = true;

  time.timeZone = "America/Montevideo";

  services.xserver.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.desktopManager.plasma6.enable = true;

  programs.git.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  programs.zsh.enable = true;

  users.users.raf = {
    isNormalUser = true;
    description = "raf";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "input"
      "adbusers"
      "video"
    ];
  };

  environment.systemPackages = with pkgs; [
    # teamspeak6-client
    vial
    via
    qmk
    dos2unix
    bottles
  ];

  hardware.keyboard.qmk.enable = true;

  services.udev.packages = with pkgs; [
    via
    vial
    qmk-udev-rules
  ];

  has.zerotierone = true;

  has.ssh = true;
  services.openssh.settings.PasswordAuthentication = true;

  has.flatpak = {
    enable = true;
    flatpaks = [
      "org.jdownloader.JDownloader"
      "us.zoom.Zoom"
      "com.microsoft.Edge"
      "com.discordapp.Discord"
      "com.github.flxzt.rnote"
      "com.parsecgaming.parsec"
    ];
  };

  has.libvirt = false;

  vram-prio = true;

  system.stateVersion = "25.05";
}
