{ lib, ... }:

lib.nixvim.plugins.mkNeovimPlugin {
  name = "blender";
  moduleName = "blender";
  package = "blender-nvim";

  maintainers = [ lib.maintainers.lucasbclarke ];
}
