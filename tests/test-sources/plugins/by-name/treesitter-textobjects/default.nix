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
}
