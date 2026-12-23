{
  empty = {
    plugins.blood.enable = true;

    extraConfigLuaPost = ''
      assert(vim.filetype.match({ filename = "main.blood" }) == "blood")
      vim.cmd.setfiletype("blood")
      assert(vim.bo.commentstring == "// %s")
      assert(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()])
      assert(vim.treesitter.query.get("blood", "highlights"))
    '';
  };

  example = {
    plugins.blood.enable = true;
    lsp.servers.blood.enable = true;

    extraConfigLuaPost = ''
      assert(vim.lsp.is_enabled("blood"))
      local server = vim.lsp.config.blood
      assert(vim.deep_equal(server.cmd, { "blood", "lsp" }))
      assert(vim.deep_equal(server.filetypes, { "blood" }))
    '';
  };
}
