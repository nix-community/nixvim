{
  lib,
  pkgs,
  config,
  ...
}:
lib.nixvim.plugins.mkNeovimPlugin {
  name = "blood";
  url = "https://github.com/anomalyco/tree-sitter-blood";
  maintainers = [ lib.maintainers.motheki ];
  description = ''
    Filetype detection, line comments and Tree-sitter highlighting for [Blood](https://github.com/anomalyco/blood).

    To use the compiler's language server for diagnostics, hover information and
    go-to-definition, also set `lsp.servers.blood.enable = true`. Install `blood`
    on your `PATH` or set `lsp.servers.blood.package` to a Blood toolchain.

    Use `K` to see a symbol's type or signature. Blood 0.0.19 supports hover
    information but does not provide LSP inlay hints.
  '';

  package = lib.mkOption (
    {
      type = lib.types.package;
      description = "The Blood Tree-sitter parser and queries packaged for Neovim.";
      defaultText = lib.literalMD "The [upstream Blood grammar](https://github.com/anomalyco/tree-sitter-blood) packaged for Neovim.";
    }
    // lib.optionalAttrs (!config.isDocs) {
      default = pkgs.neovimUtils.grammarToPlugin (
        pkgs.tree-sitter.buildGrammar {
          language = "blood";
          version = "0-unstable-2026-12-22";
          src = pkgs.fetchFromGitHub {
            owner = "anomalyco";
            repo = "tree-sitter-blood";
            rev = "53868306130cb4039580b2d12bf9d57684f93ab8";
            hash = "sha256-5QUow1++wPsIuoDDuCIO/WQfLENPzgGqlgAFRE8BxIc=";
          };
        }
      );
    }
  );

  hasSettings = false;
  hasLuaConfig = false;
  callSetup = false;

  extraConfig = {
    filetype.extension.blood = lib.mkDefault "blood";
    extraFiles."ftplugin/blood.lua".text = ''
      vim.bo.commentstring = "// %s"
      vim.treesitter.start()
      vim.b.undo_ftplugin = (vim.b.undo_ftplugin and vim.b.undo_ftplugin .. " | " or "")
        .. "setlocal commentstring< | call v:lua.vim.treesitter.stop()"
    '';

    lsp.servers.blood.config = {
      cmd = lib.mkDefault [
        "blood"
        "lsp"
      ];
      filetypes = lib.mkDefault [ "blood" ];
      root_markers = lib.mkDefault [
        "workspace.blood"
        "package.blood"
        ".git"
      ];
    };
  };
}
