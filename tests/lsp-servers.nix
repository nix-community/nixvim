{
  lib,
  nixvimConfiguration,
  name ? "lsp-all-servers",
}:
let
  _file = ./lsp-servers.nix;

  unsupported =
    builtins.attrNames (import ../plugins/lsp/language-servers/_renamed.nix)
    ++ lib.importJSON ../generated/unsupported-lspconfig-servers.json;

  enable-lsp-module = {
    inherit _file;

    plugins.lsp = {
      enable = true;

      servers = {
        hls = {
          installGhc = true;
        };
        rust_analyzer = {
          installCargo = true;
          installRustc = true;
        };
      };
    };
  };

  enable-servers-module =
    {
      lib,
      options,
      ...
    }:
    let

      disabled = [
        # TODO: 2026-12-25 transitive python3Packages.oelint-parser fails pythonRuntimeDepsCheck (deprecated~=1.2 vs 3.0.1)
        "bitbake_language_server"

        # TODO: 2026-12-25 ccls fails to build against Clang 23 (CompilerInstance::createFileManager)
        "ccls"

        # TODO: 2026-12-25 cmake-format fails pythonMetadataCheckPhase (breaks cmake-language-server nativeCheckInputs)
        # https://github.com/NixOS/nixpkgs/issues/607189
        "cmake"

        # TODO: 2026-12-25 lsp-ai fails to compile (sqlx-postgres rustc E0277)
        "lsp_ai"

        # TODO: 2026-12-25 nixd fails to build against LLVM 23
        # https://github.com/NixOS/nixpkgs/issues/607435
        # Fixed in https://github.com/NixOS/nixpkgs/pull/606829
        "nixd"

        # TODO: 2026-11-10 transitive dependency posthog is marked broken
        # https://github.com/NixOS/nixpkgs/issues/581042
        "vectorcode_server"

        # TODO: 2026-10-05 atopile fails to compile: uintptr_t requires <cstdint>
        "atopile"

        # 2026-08-16: broken dependency "sv-lang"
        "veridian"

        # 2026-07-12 dependency z3 has a build failure
        "fstar"

        # 2026-07-02 insecure dependency (pnpm-9.15.9)
        "stylelint_lsp"
        "volar"
        "vue_ls"

        # 2026-02-02 build failure
        "crystalline"

        # TODO: 2025-07-25 build failure
        "mint"

        # TODO: 2025-11-15 swift build failure
        # https://github.com/NixOS/nixpkgs/issues/461474
        "sourcekit"

        # DEPRECATED SERVERS
        # See https://github.com/neovim/nvim-lspconfig/blob/master/lua/lspconfig.lua
        "ruff_lsp"
        "typst_lsp"

        # TODO: 2026-01-23 build failure
        "shopify_theme_ls"
      ];
    in
    {
      inherit _file;

      plugins.lsp.servers = lib.pipe options.plugins.lsp.servers [
        (lib.mapAttrs (
          server: opts:
          let
            # Some servers are defined using mkUnpackagedOption whose default will throw
            pkg = builtins.tryEval opts.package.default;
            hasPkg = opts ? package.default && pkg.success;
            isUnfree = pkg.value.meta.unfree or false;
            isDisabled = lib.elem server disabled;
          in
          {
            enable = !isDisabled;
          }
          // lib.optionalAttrs (hasPkg -> isUnfree) {
            package = null;
          }
        ))
        (lib.filterAttrs (server: _: !(lib.elem server unsupported)))
      ];

      # TODO 2025-10-01
      # Calls `require("lspconfig")` which is deprecated, producing a warning
      plugins.idris2.enable = false;
    };

  result = nixvimConfiguration.extendModules {
    modules = [
      enable-lsp-module
      enable-servers-module
      { test.name = name; }
    ];
  };
in
result.config.build.test
