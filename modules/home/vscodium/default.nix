{
  pkgs,
  lib,
  inputs,
  ...
}:
let
  vscode-tau = inputs.vscode-tau.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        yzhang.markdown-all-in-one
        golang.go
        sumneko.lua
        llvm-vs-code-extensions.vscode-clangd
        dotjoshjohnson.xml
        esbenp.prettier-vscode
        jgclark.vscode-todo-highlight
        mechatroner.rainbow-csv
        bbenoist.nix
        bradlc.vscode-tailwindcss
        ziglang.vscode-zig
        rust-lang.rust-analyzer
        oracle.oracle-java
        vscode-tau.default
      ];

      userSettings = lib.importJSON ./settings.json;
    };
  };

  home.packages = with pkgs; [
    # -----------------------------------------------------
    # Build tools
    # -----------------------------------------------------
    jdk
    cargo
    go

    # -----------------------------------------------------
    # Language server
    # -----------------------------------------------------
    gopls
    mdx-language-server
    kotlin-language-server
    astro-language-server
    yaml-language-server
    tailwindcss-language-server
    lua-language-server
    java-language-server
    nil
    # Standalone command line tools for C++ development, contains clangd
    clang-tools
    rust-analyzer
    # Tinymist is an integrated language service for Typst
    tinymist
  ];
}
