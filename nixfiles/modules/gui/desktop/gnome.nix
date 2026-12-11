# GNOME desktop environment configuration

{ config, pkgs, lib, ... }:

let
  cfg = config.custom.gui.desktop.gnome;
in {
  options.custom.gui.desktop.gnome.enable = lib.mkEnableOption "GNOME desktop environment";
  
  config = lib.mkIf cfg.enable {
    environment = {
      gnome.excludePackages = (with pkgs; [
        epiphany
        geary
        gnome-tour
        totem
        yelp
      ]);

      systemPackages = (with pkgs; [
        blanket
        dconf-editor
        gitte
        gjs # https://github.com/NixOS/nixpkgs/issues/547995
        gnome-firmware
        gnome-kra-ora-thumbnailer
        gnome-tweaks
        kora-icon-theme
        papers
        rufin
      ]) ++
      (lib.optional config.programs.steam.enable pkgs.adwsteamgtk);
    };

    programs = {
      firefox = lib.mkIf config.programs.firefox.enable {
        nativeMessagingHosts.packages = [ pkgs.gnomeExtensions.gsconnect ];
        preferences = {
          "browser.gnome-search-provider.enabled" = true;
        };
      };

      kdeconnect = {
        enable = lib.mkDefault true;
        package = lib.mkDefault pkgs.gnomeExtensions.gsconnect;
      };

      nautilus-open-any-terminal = {
        enable = lib.mkDefault true;
        terminal = lib.mkDefault "alacritty";
      };
    };

    qt = {
      enable = lib.mkDefault true;
      platformTheme = lib.mkDefault "gnome";
      style = lib.mkDefault "adwaita";
    };

    services = {
      switcherooControl.enable = config.hardware.nvidia.prime.offload.enable;
      desktopManager.gnome.enable = true;
      displayManager.gdm.enable = true;
    };
  };
}

