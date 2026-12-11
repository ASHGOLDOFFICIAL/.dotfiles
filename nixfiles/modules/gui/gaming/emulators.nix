{ config, pkgs, lib, ... }:

let
  cfg = config.custom.gui.gaming.emulators;
  retroarchJoypadAutoconfig =
    pkgs.retroarch-joypad-autoconfig.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        cp -f ${./autoconfig/udev}/*.cfg "$out/share/libretro/autoconfig/udev/"
      '';
    });
  retroarchRemaps = pkgs.runCommand "retroarch-remaps" {} ''
    mkdir -p "$out"
    cp -r ${./remaps}/. "$out/"
  '';
in {
  options.custom.gui.gaming.emulators = {
    enable = lib.mkEnableOption "emulators";
    
    pc = lib.mkEnableOption "retro PC emulators";
    fifthGeneration = lib.mkEnableOption "fifth generation emulators";
    sixthGeneration = lib.mkEnableOption "sixth generation emulators";
    seventhGeneration = lib.mkEnableOption "seventh generation emulators";
    
    retroarchExtraConfig = lib.mkOption {
      default = {};
      example = {
        video_driver = "vulkan";
        video_refresh_rate = "144.000000";
      };
      description = "Additional settings that may vary diffrent machines.";
      type = with lib.types; attrsOf str;
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; ([
      skyscraper
      mame
      mame-tools

      (wrapRetroArch {
        cores = with libretro; [
          beetle-pce       # pcenginecd
          beetle-pce-fast  # pcenginecd
          beetle-wswan     # wonderswan
          bsnes            # snes
          fceumm           # nes
          gambatte         # gb, gbc
          genesis-plus-gx  # genesis
          mesen            # nes
          mesen-s          # snes
          mgba             # bga
          nestopia         # nes
          puae             # amiga
          sameboy          # gb, gbc
          snes9x           # snes
        ] ++

        lib.optionals cfg.pc [
          bluemsx          # msx
          dosbox           # dos
          dosbox-pure      # dos
          # fmsx             # msx
          np2kai           # pc98
          puae             # amiga
        ] ++

        lib.optionals cfg.fifthGeneration [
          beetle-psx-hw    # psx
          beetle-saturn    # saturn
          melonds          # nds
          mupen64plus      # n64
          parallel-n64     # n64
          swanstation      # psx
        ] ++

        lib.optionals cfg.sixthGeneration [
          dolphin          # gc
          flycast          # dreamcast
        ] ++

        lib.optionals cfg.seventhGeneration [
          dolphin          # wii
        ];

        settings = {
          # Directories
          assets_directory = "${pkgs.retroarch-assets}/share/retroarch/assets";
          joypad_autoconfig_dir = "${retroarchJoypadAutoconfig}/share/libretro/autoconfig";
          libretro_info_path = "${pkgs.libretro-core-info}/share/retroarch/cores";
          input_remapping_directory = "${retroarchRemaps}";

          # General
          content_runtime_log_aggregate = "true";
          gamemode_enable = if config.programs.gamemode.enable then "true" else "false";
          input_max_users = "2";
          quit_on_close_content = "2"; # CLI
          video_fullscreen = "true";

          # Input
          input_joypad_driver = "udev";
          input_autodetect_enable = "true";
          input_remap_binds_enable = "true";
          auto_remaps_enable = "true";

          # Menu & Theme
          menu_driver = "ozone";
          menu_shader_pipeline = "2";
          menu_swap_ok_cancel_buttons = "false"; # Japanese
          ozone_menu_color_theme = "12";
          xmb_menu_color_theme = "1";

          # RetroAchievements
          cheevos_enable = "true";
          cheevos_hardcore_mode_enable = "true";
        } // cfg.retroarchExtraConfig;
      })
    ] ++

    lib.optionals cfg.fifthGeneration [
      melonds      # nds
      ppsspp       # psp
    ] ++

    lib.optionals cfg.sixthGeneration [
      dolphin-emu  # gc, wii
      pcsx2        # ps2
      xemu         # xbox
    ] ++

    lib.optionals cfg.seventhGeneration [
      dolphin-emu  # gc, wii
      rpcs3        # ps3
    ]);
  };
}
