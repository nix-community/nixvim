{ pkgs }:
{
  empty = {
    plugins = {
      treesitter.enable = true;
      treesitter-textobjects.enable = true;
    };
  };

  example = {
    # Check that the settings reach the plugin
    extraConfigLuaPost = ''
      local config = require("nvim-treesitter-textobjects.config")
      assert(config.select.lookahead == true, "select.lookahead was not applied")
      assert(config.select.selection_modes["@function.outer"] == "V", "select.selection_modes was not applied")
      assert(config.select.include_surrounding_whitespace == true, "select.include_surrounding_whitespace was not applied")
    '';

    plugins = {
      treesitter.enable = true;
      treesitter-textobjects = {
        enable = true;

        settings = {
          select = {
            enable = true;
            disable.__empty = { };
            lookahead = true;
            selection_modes = {
              "@parameter.outer" = "v";
              "@function.outer" = "V";
              "@class.outer" = "<c-v>";
            };
            include_surrounding_whitespace = true;
          };
          swap = {
            enable = true;
            disable.__empty = { };
          };
          move = {
            enable = true;
            disable.__empty = { };
            set_jumps = true;
          };
          lsp_interop = {
            enable = true;
            border = "none";
            floating_preview_opts.__empty = { };
          };
        };
      };
    };
  };

  # The legacy (master) branch is configured through `nvim-treesitter.configs`
  legacy = {
    # Plugins register their modules after init.lua, so check this in `after/plugin`
    extraFiles."after/plugin/check-textobjects.lua".text = ''
      local config = require("nvim-treesitter.configs").get_module("textobjects.select")
      assert(config.enable == true, "select.enable was not applied")
      assert(config.lookahead == true, "select.lookahead was not applied")
      assert(config.keymaps["af"] == "@function.outer", "select.keymaps was not applied")
    '';

    plugins = {
      treesitter = {
        enable = true;
        package = pkgs.vimPlugins.nvim-treesitter-legacy;
      };
      treesitter-textobjects = {
        enable = true;
        package = pkgs.vimPlugins.nvim-treesitter-textobjects-legacy;

        settings.select = {
          enable = true;
          lookahead = true;
          keymaps.af = "@function.outer";
        };
      };
    };
  };
}
