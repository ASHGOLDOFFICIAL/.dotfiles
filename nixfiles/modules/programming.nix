# Default programming apps configuration

{ config, pkgs, lib, ... }:

let
  cfg = config.custom.programming;
in {
  options.custom.programming.enable = lib.mkEnableOption "default programming";
  
  config = lib.mkIf cfg.enable {
    environment = {
      systemPackages = with pkgs; ([
        android-studio
        claude-code
        gh
        godot
        grpcui
        jetbrains.idea
        jetbrains.pycharm
        tiled
        python3
      ]);
    };

    nixpkgs.config.permittedInsecurePackages = [
      # godot
      "dotnet-sdk-6.0.428"
    ];

    programs = {
      git.enable = lib.mkDefault true;
      vscode = {
        enable = true;
        extensions = with pkgs.vscode-extensions; [
          a5huynh.vscode-ron
          bbenoist.nix
          drblury.protobuf-vsc
          github.vscode-github-actions
          golang.go
          k--kato.intellij-idea-keybindings
          nefrob.vscode-just-syntax
          rust-lang.rust-analyzer
          tamasfe.even-better-toml
        ] ++ (with pkgs.pkgs.vscode-marketplace; [
          renpy.language-renpy
        ]);
      };
      wireshark = {
        enable = true;
        package = pkgs.wireshark;
      };
    };

    virtualisation = {
      podman = {
        enable = true;
        defaultNetwork.settings.dns_enabled = true;
        dockerSocket.enable = true;
        dockerCompat = true;
      };
    };
  };
}

