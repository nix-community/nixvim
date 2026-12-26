{
  example = {
    plugins.lsp = {
      enable = true;

      servers.nixd = {
        enable = true;
        # TODO: 2026-12-25 nixd fails to build against LLVM 23
        # https://github.com/NixOS/nixpkgs/issues/607435
        # Fixed in https://github.com/NixOS/nixpkgs/pull/606829
        package = null;

        settings = {
          nixpkgs.expr = ''
            import (builtins.getFlake "/home/lyc/workspace/CS/OS/NixOS/flakes").inputs.nixpkgs { }
          '';

          formatting = {
            command = [ "nixpkgs-fmt" ];
          };

          options = {
            nixos.expr = ''
              (builtins.getFlake "/home/lyc/flakes").nixosConfigurations.adrastea.options
            '';

            home-manager.expr = ''
              (builtins.getFlake "/home/lyc/flakes").homeConfigurations."lyc@adrastea".options
            '';
          };
        };
      };
    };
  };
}
