{
  empty = {
    plugins.fyler.enable = true;
  };

  defaults = {
    plugins.fyler = {
      enable = true;
      settings = {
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
    };
  };
}
