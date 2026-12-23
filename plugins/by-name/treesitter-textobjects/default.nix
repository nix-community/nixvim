{ lib, config, ... }:
lib.nixvim.plugins.mkNeovimPlugin {
  name = "treesitter-textobjects";
  package = "nvim-treesitter-textobjects";
  moduleName = "nvim-treesitter-textobjects";
  maintainers = [ lib.maintainers.GaetanLepage ];

  description = ''
    Syntax-aware textobjects using tree-sitter.

    > [!WARNING]
    > Upstream refactored this plugin so textobject keymaps are no longer configured through
    > `require("nvim-treesitter.configs").setup({ textobjects = ... })`.
    > Define keymaps through Neovim's keymap API instead, for example with nixvim's top-level
    > `keymaps` option and calls to `require("nvim-treesitter-textobjects.<module>")`.
  '';

  # TODO: introduced 2025-10-17: remove after 26.05
  inherit (import ./deprecations.nix lib) deprecateExtraOptions optionsRenamedToSettings imports;

  settingsExample = {
    select.lookahead = true;
    move.set_jumps = false;
  };

  extraConfig =
    cfg:
    let
      # The legacy (master) branch has no `setup()`, it is configured through `nvim-treesitter.configs`
      isLegacy = lib.hasInfix "nvim-treesitter-textobjects-legacy" (lib.getName cfg.package);
    in
    {
      warnings = lib.nixvim.mkWarnings "plugins.treesitter-textobjects" {
        when = !config.plugins.treesitter.enable;
        message = "This plugin needs treesitter to function as intended.";
      };

      plugins.treesitter-textobjects.callSetup = lib.mkIf isLegacy (lib.mkDefault false);
      plugins.treesitter.settings = lib.mkIf isLegacy { textobjects = cfg.settings; };
    };
}
