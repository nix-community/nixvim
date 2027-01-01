{
  lib,
  config,
  pkgs,
  ...
}:
let
  inherit (lib) types;

  cfg = config.dependencies;

  mkDependencyOption = name: properties: {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether to add ${name} to dependencies.";
    };

    package =
      lib.mkPackageOption pkgs name properties
      # Handle example manually so that we can embed the original attr-path within
      # the literalExpression object. This simplifies testing the examples.
      // lib.optionalAttrs (builtins.isList properties.example) {
        example = {
          _type = "literalExpression";
          text = "pkgs.${lib.showAttrPath properties.example}";
          path = properties.example;
        };
      }
      // lib.optionalAttrs (literalExpressionType.check properties.example) {
        inherit (properties) example;
      };

    packageFallback = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        When enabled, the ${name} package will be added to the end of the `PATH` _(suffix)_ instead of the beginning _(prefix)_.

        This can be useful if you want local versions (e.g. from a devshell) to override the Nixvim version.
      '';
    };
  };

  # Motivation:
  # If one were to define `__depPackages.foo.default = "gzip";` in two places (by accident),
  # the module system would merge the two definitions as `["gzip" "gzip"]`.
  #
  # Solution:
  # -> Make attrPathType unique so the option can only be set once.
  attrPathType =
    with types;
    unique { message = "attrPathType must be unique"; } (coercedTo str lib.toList (listOf str));

  literalExpressionType = lib.types.mkOptionType {
    name = "literal-expression";
    description = "literal expression";
    descriptionClass = "noun";
    merge = lib.options.mergeEqualOption;
    check = v: v ? _type && (v._type == "literalExpression" || v._type == "literalMD");
  };

  enabledPackages = lib.pipe cfg [
    # Skip removed-option stubs added by mkRemovedOptionModule, whose values throw on evaluation
    (lib.filterAttrs (name: _: config.__depPackages ? ${name}))
    builtins.attrValues
    (lib.filter (p: p.enable))
    (lib.partition (p: p.packageFallback))
    (lib.mapAttrs (_: map (p: p.package)))
    (parts: {
      prefix = parts.wrong;
      suffix = parts.right;
    })
  ];
in
{
  imports = [
    (lib.mkRemovedOptionModule [ "dependencies" "distant" ] ''
      The `distant` CLI was removed from nixpkgs as unmaintained: https://github.com/NixOS/nixpkgs/pull/605709.
      Remove `dependencies.distant` from your configuration.
    '')
  ];

  options = {
    __depPackages = lib.mkOption {
      type = types.attrsOf (
        types.submodule {
          options = {
            default = lib.mkOption {
              type = attrPathType;
              description = ''
                Attribute path for this dependency's default package, relative to `pkgs`.
              '';
              example = "git";
            };

            example = lib.mkOption {
              type = types.nullOr (types.either attrPathType literalExpressionType);
              description = ''
                Attribute path for an alternative package that provides dependency, relative to `pkgs`.
              '';
              example = "gitMinimal";
              default = null;
            };
          };
        }
      );
      description = ''
        A set of dependency packages, used internally to construct the `dependencies.<name>` options.
      '';
      default = { };
      example = {
        curl.default = "curl";
        git = {
          default = "git";
          example = "gitMinimal";
        };
      };
      internal = true;
      visible = false;
    };

    dependencies = lib.mapAttrs mkDependencyOption config.__depPackages;
  };

  config = {
    extraPackages = enabledPackages.prefix;
    extraPackagesAfter = enabledPackages.suffix;

    __depPackages = {
      bat.default = "bat";
      claude-code.default = "claude-code";
      codeium.default = "codeium";
      codex.default = "codex";
      copilot.default = "github-copilot-cli";
      coreutils = {
        default = "coreutils";
        example = "uutils-coreutils";
      };
      cornelis.default = "cornelis";
      ctags.default = "ctags";
      curl.default = "curl";
      cspell.default = "cspell";
      direnv.default = "direnv";
      efm-langserver.default = "efm-langserver";
      fd.default = "fd";
      fish.default = "fish";
      flutter.default = "flutter";
      fzf = {
        default = "fzf";
        example = "skim";
      };
      gcc.default = "gcc";
      gemini.default = "gemini-cli";
      gh.default = "gh";
      git = {
        default = "git";
        example = "gitMinimal";
      };
      glow.default = "glow";
      go.default = "go";
      godot.default = "godot_4";
      grep.default = "gnugrep";
      gzip.default = "gzip";
      imagemagick.default = "imagemagick";
      jujutsu.default = "jujutsu";
      jupytext.default = [
        "python313Packages"
        "jupytext"
      ];
      just.default = "just";
      lazygit.default = "lazygit";
      lean.default = "lean4";
      ledger.default = "ledger";
      llm-ls.default = "llm-ls";
      manix.default = "manix";
      nixpkgs-fmt.default = "nixpkgs-fmt";
      nodejs = {
        default = "nodejs";
        example = "nodejs_22";
      };
      opencode.default = "opencode";
      plantuml.default = "plantuml";
      python3.default = "python3";
      ripgrep.default = "ripgrep";
      roslyn_ls.default = "roslyn-ls";
      rust-analyzer.default = "rust-analyzer";
      rzls.default = "rzls";
      sd.default = "sd";
      sed.default = "gnused";
      skim.default = "skim";
      sioyek.default = "sioyek";
      sqlite.default = "sqlite";
      television.default = "television";
      texpresso.default = "texpresso";
      tinymist.default = "tinymist";
      tmux.default = "tmux";
      tree-sitter.default = "tree-sitter";
      typst.default = "typst";
      ueberzug.default = "ueberzugpp";
      util-linux.default = "util-linux";
      vectorcode.default = "vectorcode";
      websocat.default = "websocat";
      wezterm.default = "wezterm";
      which.default = "which";
      xxd.default = [
        "unixtools"
        "xxd"
      ];
      yazi.default = "yazi";
      yq.default = "yq";
      zf.default = "zf";
      zk.default = "zk";
    };
  };
}
