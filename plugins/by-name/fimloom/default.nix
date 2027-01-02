{ lib, ... }:
lib.nixvim.plugins.mkNeovimPlugin {
  name = "fimloom";
  description = "Local fill-in-the-middle code completion for Neovim.";
  url = "https://github.com/AnkurAlpha/fimloom.nvim/";
  package = "fimloom-nvim";
  maintainers = [ lib.maintainers.AnkurAlpha ];

  dependencies = [ "curl" ];

  settingsExample = {
    provider = "llamacpp";
    endpoint = "http://127.0.0.1:9012";
    server.auto_start = false;
  };
}
