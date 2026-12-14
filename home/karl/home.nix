{
  config,
  pkgs,
  lib,
  inputs,
  user,
  ...
}:
{
  imports = [
    ./theme.nix
  ];

  nixpkgs.config = {
    allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        # Add additional package names here
        "obsidian"
        "discord"
        "discord-unwrapped"
      ];
    permittedInsecurePackages = [
      "librewolf-bin-152.0-1"
      "librewolf-bin-unwrapped-152.0-1"
    ];
  };

  home = {
    username = "${user}";
    homeDirectory = "/home/${user}";

    # This value determines the home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update home Manager without changing this value. See
    # the home Manager release notes for a list of state version
    # changes in each release.
    stateVersion = "26.05";

    # Packages that should be installed to the user profile.
    packages = with pkgs; [
      # Utility
      thunderbird
      audacious
      pix
      gimp
      proton-vpn
      qbittorrent

      # Programming
      obsidian
      godot_4

      # Messaging
      signal-desktop
      telegram-desktop
      discord
    ];

    file = {
      ".config/wallpapers/default.jpg" = {
        source = ./config/wallpapers/ghibli.jpg;
        recursive = true;
      };
    };
  };
}
