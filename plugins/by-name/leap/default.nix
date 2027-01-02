{
  lib,
  ...
}:
lib.nixvim.plugins.mkNeovimPlugin {
  name = "leap";
  package = "leap-nvim";

  maintainers = [ lib.maintainers.khaneliman ];

  callSetup = false;
  extraConfig = cfg: {
    plugins.leap.luaConfig.content =
      let
        toLua = lib.nixvim.lua.toLua' { removeEmptyAttrValues = false; };
      in
      # Leap exposes opts through __index. Replacing the table would shadow its live settings.
      lib.optionalString (cfg.settings != { }) ''
        do
          local opts = require("leap").opts
          for key, value in pairs(vim.tbl_deep_extend("force", opts, ${toLua cfg.settings})) do
            opts[key] = value
          end
        end
      '';
  };

  # TODO: Added 2025-11-07. Remove after 26.05
  imports = [
    (lib.mkRemovedOptionModule [
      "plugins"
      "leap"
      "addDefaultMappings"
    ] "See `:help leap-mappings` to update your config")
  ];

  # TODO: Deprecated 2025-10-04
  inherit (import ./deprecations.nix)
    optionsRenamedToSettings
    deprecateExtraOptions
    ;
}
