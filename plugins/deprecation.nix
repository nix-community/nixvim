{ lib, ... }:
let
  deprecated = {
    # Added 2025-10-22
    tailwind-tools = ''
      The upstream GitHub project for tailwind-tools is archived, and enabling this plugin triggers an lspconfig deprecation warning.
      Consider disabling it or switching to an alternative.
    '';
  };
  removed.plugins = {
    # Added 2026-12-25
    distant = ''
      The `distant` CLI and `vimPlugins.distant-nvim` plugin were removed from nixpkgs as unmaintained: https://github.com/NixOS/nixpkgs/pull/605709.
      Remove `plugins.distant` from your configuration.
    '';

    # Added 2026-12-25
    femaco = ''
      `vimPlugins.nvim-FeMaco-lua` was removed from nixpkgs because it was not updated for the `nvim-treesitter` rewrite.
      Remove `plugins.femaco` from your configuration.
    '';

    # Added 2026-12-25
    treesitter-refactor = ''
      The upstream `nvim-treesitter-refactor` repository is archived, and nixpkgs removed `vimPlugins.nvim-treesitter-refactor`: https://github.com/NixOS/nixpkgs/pull/600928.
      Remove `plugins.treesitter-refactor` from your configuration.
    '';

    # Added 2026-10-05
    cmp-tabnine = ''
      TabNine's source and binary downloads are no longer available.
      The executable was removed from nixpkgs: https://github.com/NixOS/nixpkgs/pull/569768.
      Remove `plugins.cmp-tabnine` from your configuration and select another completion source.
    '';

    # Added 2023-08-29
    treesitter-playground = ''
      The `treesitter-playground` plugin has been deprecated since the functionality is included in Neovim.
      Use:
      - `:Inspect` to show the highlight groups under the cursor
      - `:InspectTree` to show the parsed syntax tree ("TSPlayground")
      - `:PreviewQuery` to open the Query Editor (Nvim 0.10+)
    '';

    # Added 2025-03-30
    packer = ''
      The `packer` plugin manager has been unmaintained for several years.
      It is recommended to use `plugins.pckr` or `plugins.lazy` instead.
    '';

    # Added 2025-10-06
    rust-tools = ''
      The `rust-tools` project has been abandoned.
      It is recommended to use `rustaceanvim` instead.
    '';

    # Added 2025-10-14
    nvim-osc52 = ''
      The `nvim-osc52` plugin is obsolete.
      As of Neovim 0.10, native support for OSC52 has been added.
      See `:h clipboard-osc52` for more details: https://neovim.io/doc/user/provider.html#clipboard-osc52
    '';
  };
  renamed.plugins = {
    # Added 2024-09-17
    surround = "vim-surround";
    # Added 2025-10-06
    presence-nvim = "presence";
    # Added 2025-11-07
    ethersync = "teamtype";
    # Added 2026-01-24
    vscode-diff = "codediff";
  };
in
{

  imports =
    # TODO: introduced 2025-04-19
    [
      (lib.mkRenamedOptionModule
        [ "plugins" "codeium-nvim" "enable" ]
        [ "plugins" "windsurf-nvim" "enable" ]
      )
      (lib.mkRenamedOptionModule
        [ "plugins" "codeium-vim" "enable" ]
        [ "plugins" "windsurf-vim" "enable" ]
      )
    ]
    ++ lib.foldlAttrs (
      acc: scope: removed':
      acc ++ lib.mapAttrsToList (name: msg: lib.mkRemovedOptionModule [ scope name ] msg) removed'
    ) [ ] removed
    ++ lib.foldlAttrs (
      acc: scope: renamed':
      acc ++ lib.mapAttrsToList (old: new: lib.mkRenamedOptionModule [ scope old ] [ scope new ]) renamed'
    ) [ ] renamed
    ++ [
      (
        { config, ... }:
        {
          warnings = lib.foldlAttrs (
            warnings: plugin: msg:
            warnings
            ++ lib.nixvim.mkWarnings "plugins.${plugin}" {
              when = config.plugins.${plugin}.enable;
              message = ''
                This plugin has been deprecated.
                ${msg}
              '';
            }
          ) [ ] deprecated;
        }
      )
    ];
}
