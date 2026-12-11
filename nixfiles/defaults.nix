{ config, pkgs, pkgsStable, pkgsUnstable, lib, ... }@args:

{
  imports = [ ./modules ];
  
  boot = {
    loader = {
      systemd-boot.enable = lib.mkDefault true;
      efi.canTouchEfiVariables = lib.mkDefault true;
    };
    plymouth.enable = lib.mkDefault false;
  };
  
  i18n = {
    defaultLocale = lib.mkDefault "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = lib.mkDefault "ru_RU.UTF-8";
      LC_IDENTIFICATION = lib.mkDefault "ru_RU.UTF-8";
      LC_MEASUREMENT = lib.mkDefault "ru_RU.UTF-8";
      LC_MONETARY = lib.mkDefault "ru_RU.UTF-8";
      LC_NAME = lib.mkDefault "en_US.UTF-8";
      LC_NUMERIC = lib.mkDefault "ru_RU.UTF-8";
      LC_PAPER = lib.mkDefault "ru_RU.UTF-8";
      LC_TELEPHONE = lib.mkDefault "ru_RU.UTF-8";
      LC_TIME = lib.mkDefault "en_US.UTF-8";
    };
  };
  
  networking = {
    networkmanager.enable = lib.mkDefault true;
  };
  
  nix = {
    gc = {
      automatic = lib.mkDefault true;
      dates = lib.mkDefault "weekly";
      options = lib.mkDefault "--delete-older-than 7d";
    };
    settings = {
      auto-optimise-store = lib.mkDefault true;
      experimental-features = [ "flakes" "nix-command" ];
    };
  };

  nixpkgs.config.allowUnfree = lib.mkDefault true;

  programs.nh.enable = lib.mkDefault true;

  security.rtkit.enable = lib.mkDefault true;

  services = {
    flatpak.enable = true;
    fwupd.enable = lib.mkDefault true;
    pipewire = {
      enable = lib.mkDefault true;
      alsa.enable = lib.mkDefault true;
      alsa.support32Bit = lib.mkDefault true;
      pulse.enable = lib.mkDefault true;
    };
    zapret2 = {
      enable = true;
      profiles = {
        default = {
          hosts = {
            autodetect.enable = true;
            include = [
              "cachix.org"
              "nixos.org"
            ];
            exclude = [ "ru" ];
          };
          parameters = [
            "--filter-tcp=443"
            "--payload=tls_client_hello"
            "--lua-desync=fake:blob=fake_default_tls:tcp_ts=-1000:repeats=1"
            "--lua-desync=fakedsplit:pos=1,midsld:tcp_ts=-1000"
          ];
        };
      };
    };
  };

  system.stateVersion = "24.05";
  time.timeZone = lib.mkDefault "Asia/Yekaterinburg";
}
