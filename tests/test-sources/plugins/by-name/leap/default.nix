{ lib }:
let
  # https://github.com/nix-community/nixvim/issues/1698
  autojumpDisabled = safeLabels: {
    plugins.leap = {
      enable = true;
      settings.safe_labels = safeLabels;
    };

    extraConfigLuaPost = ''
      assert(#require("leap.opts").safe_labels == 0, "Leap still has safe labels")
    '';
  };
in
{
  empty = {
    plugins.leap.enable = true;
  };

  autojump-disabled = autojumpDisabled [ ];
  autojump-disabled-explicit = autojumpDisabled { __empty = null; };

  example = {
    plugins.leap = {
      enable = true;
      settings = {
        max_phase_one_targets = 10;
        highlight_unlabeled_phase_one_targets = false;
        max_highlighted_traversal_targets = 10;
        case_sensitive = false;
        equivalence_classes = [ " \t\r\n" ];
        substitute_chars = {
          "\r" = "¬";
        };
        safe_labels = lib.stringToCharacters "sfnut/SFNLHMUGT?Z";
        labels = lib.stringToCharacters "sfnjklhodwembuyvrgtcx/zSFNJKLHODWEMBUYVRGTCX?Z";
        keys.prev_target = "<tab>";
      };
    };

    extraConfigLuaPost = ''
      local keys = require("leap.opts").keys
      assert(keys.prev_target == "<tab>", "Leap ignored the custom binding")
      assert(keys.next_target, "Leap lost the default binding")
    '';
  };
}
