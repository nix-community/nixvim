{ lib, pkgs, ... }:
lib.nixvim.plugins.mkNeovimPlugin {
  name = "fimloom";
  description = "Local fill-in-the-middle code completion for Neovim.";
  url = "https://github.com/AnkurAlpha/fimloom.nvim/";
  maintainers = [
    (lib.maintainers.AnkurAlpha or {
      name = "Ankur Kumar";
      github = "AnkurAlpha";
      githubId = 132189303;
    }
    )
  ];

  package = lib.mkOption {
    type = lib.types.nullOr lib.types.package;
    default = pkgs.vimPlugins.fimloom-nvim or null;
    defaultText = lib.literalMD "The Nixpkgs fimloom-nvim package or a pinned FIMLoom build.";
    description = "The FIMLoom plugin package to use.";
    # The Nixvim lock may predate the Nixpkgs package.
    apply =
      package:
      if package != null then
        package
      else
        pkgs.vimUtils.buildVimPlugin {
          pname = "fimloom-nvim";
          version = "0.2.1-unstable-2026-12-22";
          src = pkgs.fetchFromGitHub {
            owner = "AnkurAlpha";
            repo = "fimloom.nvim";
            rev = "791b3d1a56f4a1d7dfe6349e1dd63a776d72531f";
            hash = "sha256-qQZyresFwe3FkpQ6zJb5FkB9UwqeM+nzEx3Uf7t5NO8=";
          };
        };
  };

  extraPackages = [ pkgs.curl ];

  settingsExample = {
    provider = "llamacpp";
    endpoint = "http://127.0.0.1:9012";
    server.auto_start = false;
  };
}
