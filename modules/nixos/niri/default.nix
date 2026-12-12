{
  config,
  lib,
  lib-flake,
  pkgs,
  ...
}:
let
  cfg = config.kiyo.niri;
in
{
  options.kiyo.niri = {
    enable = lib-flake.kiyo.mkEnableDefault "niri" true;
    package = lib.mkPackageOption pkgs "niri" { };
  };

  config = lib.mkIf cfg.enable {
    programs.niri = {
      enable = cfg.enable;
      package = cfg.package;
    };

    # Enable Ozone Wayland support
    # https://nixos.wiki/wiki/Wayland
    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };

    environment.systemPackages = with pkgs; [
      swaybg
      brightnessctl
      swaynotificationcenter
      xwayland-satellite
    ];
  };
}
