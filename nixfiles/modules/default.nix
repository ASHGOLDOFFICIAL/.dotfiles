# All custom modules
{ lib, pkgs, ... }:

{
  imports = [
    ./desktop
    ./gaming
    ./media.nix
    ./firefox.nix
    ./graphics.nix
    ./programming.nix
    ./hardware
    ./server
    ./iwd.nix
  ];

  custom = {
    desktop.gnome.enable = true;
    firefox.enable = true;
  };

  environment = {
    systemPackages = with pkgs; ([
      (callPackage ../packages/ktalk.nix {})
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
      appimage-run
      btop
      colordiff
      fastfetch
      ffmpeg
      gnumake
      imagemagick
      lm_sensors
      lshw
      p7zip
      speedtest-rs
      stow
      trash-cli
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
    neovim = {
      enable = lib.mkDefault true;
      configure = {
        customRC = ''
          set autoindent
          set cursorline
          set expandtab
          set nowrap
          set number
          set relativenumber
          set shiftwidth=2
          set tabstop=2
        '';
      };
      defaultEditor = lib.mkDefault true;
    };
    proxychains = {
      enable = lib.mkDefault true;
      package = pkgs.proxychains-ng;
      proxies = {
        throne = {
          enable = true;
          type = "socks5";
          host = "127.0.0.1";
          port = 2080;
        };
      };
    };
    throne = {
      enable = true;
      tunMode.enable = true;
    };
    tmux.enable = lib.mkDefault true;
    zsh = {
      enable = lib.mkDefault true;
      autosuggestions.enable = true;
      interactiveShellInit = ''
        source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
      '';
      syntaxHighlighting.enable = true;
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
}
