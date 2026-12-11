# Default graphics apps configuration

{ config, pkgs, lib, ... }:

let
  cfg = config.custom.graphics;
in {
  options.custom.graphics.enable = lib.mkEnableOption "default graphics apps and settings";

  config = lib.mkIf cfg.enable {
    environment = {
      systemPackages = with pkgs; ([
        gimp3
        inkscape
        krita
      ]);
    };
  };
}

