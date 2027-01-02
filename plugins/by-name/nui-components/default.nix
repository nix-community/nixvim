{ lib, ... }:

lib.nixvim.plugins.mkNeovimPlugin {
  name = "nui-components";
  moduleName = "nui-components";
  package = "nui-components-nvim";

  maintainers = [ lib.maintainers.lucasbclarke ];

  hasSettings = false;
  hasLuaConfig = false;
  callSetup = false;
}
