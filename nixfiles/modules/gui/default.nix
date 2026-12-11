# Default GUI apps configuration

{ config, pkgs, lib, ... }:

let
  cfg = config.custom.gui;
in {
  options.custom.gui.enable = lib.mkEnableOption "default GUI apps and settings";

  imports = [
    ./desktop
    ./firefox.nix
    ./gaming
    ./graphics.nix
    ./media.nix
    ./programming.nix
  ];
  
  config = lib.mkIf cfg.enable {

    custom.gui = {
      desktop.gnome.enable = true;
      firefox.enable = true;
    };

    environment = {
      systemPackages = with pkgs; ([
        (callPackage ../../packages/ktalk.nix {})
        alacritty
        antimicrox
        apostrophe
        bottles
        discord
        filezilla
        keepassxc
        kitty
        libreoffice
        qbittorrent
        telegram-desktop
        thunderbird
        vesktop
      ]);
    };

    fonts.packages = with pkgs; [
      inter
      nerd-fonts.bigblue-terminal
      nerd-fonts.hack
      nerd-fonts.jetbrains-mono
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      terminus_font
      tt2020
      uni-vga
    ];

    programs = {
      throne = {
        enable = true;
        tunMode.enable = true;
      };
    };

    services = {
      xserver = {
        excludePackages = [ pkgs.xterm ];
        wacom.enable = true;
        xkb = {
          layout = lib.mkDefault "us,ru";
          variant = lib.mkDefault "";
          options = lib.mkDefault "terminate:ctrl_alt_bksp";
        };
      };
    };
  };
}

