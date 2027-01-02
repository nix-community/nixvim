let
  project = {
    plugins.project-nvim = {
      enable = true;
      # project.nvim validates save_dir before Neovim's data directory exists.
      settings.history.save_dir.__raw = "os.getenv('TMPDIR')";
    };

    # project.nvim reports an error on exit if there are no projects to save.
    extraConfigLuaPost = ''
      assert(require("project").set_pwd({ dir = vim.fn.getcwd(), method = "manual" }))
    '';
  };
in
{
  empty = project;

  telescopeEnabled = {
    imports = [ project ];
    plugins.project-nvim.enableTelescope = true;
    plugins.telescope.enable = true;
    plugins.web-devicons.enable = true;
  };

  defaults = {
    imports = [ project ];
    plugins.project-nvim.settings = {
      manual_mode = false;
      lsp = {
        enabled = true;
        ignore.__empty = { };
      };
      patterns = [
        ".git"
        "_darcs"
        ".hg"
        ".bzr"
        ".svn"
        "Makefile"
        "package.json"
      ];
      exclude_dirs.__empty = { };
      show_hidden = false;
      silent_chdir = true;
      scope_chdir = "global";
    };
  };
}
