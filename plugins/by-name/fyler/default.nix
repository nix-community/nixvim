{ lib, ... }:
lib.nixvim.plugins.mkNeovimPlugin {
  name = "fyler";
  package = "fyler-nvim";
  description = "A neovim file manager which can edit file system like a buffer with tree view";

  maintainers = [ lib.maintainers.qacow37 ];

  settingsExample = {
    auto_confirm_simple_mutation = true;
    bound_cursor = true;
    extensions = {
      git = {
        enabled = true;
      };
    };
    mappings = {
      n = {
        "-" = {
          action = "visit";
          args = {
            parent = true;
          };
          opts.desc = "Go to parent directory";
        };
        "." = {
          action = "visit";
          args = {
            cursor = true;
          };
          opts.desc = "Enter directory under cursor";
        };
      };
    };
  };
}
