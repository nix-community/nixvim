{
  unpackaged = [
    # keep-sorted start block=yes newline_separated=no
    "ada_ls"
    "agda_ls"
    "agentscript"
    "alloy_ls"
    "anakin_language_server"
    "ansiblels"
    "antlersls"
    "apex_ls"
    "armls"
    "autohotkey_lsp"
    "awk_ls"
    "azure_pipelines_ls"
    "bacon_ls"
    "basics_ls"
    "bazelrc_lsp"
    "bicep" # Bicep.Cli is packaged, but not Bicep.LangServer
    "bqls"
    "bright_script"
    "brioche"
    "bsl_ls"
    "buddy_ls"
    "bzl"
    "cairo_ls"
    "cds_lsp"
    "cir_lsp_server"
    "circom-lsp"
    "clarinet"
    "clice"
    "cobol_ls"
    "coffeesense"
    "contextive"
    # coqPackages.coq-lsp is unavailable since the bump to coq 9.0: https://github.com/NixOS/nixpkgs/pull/389454
    "coq_lsp"
    "cqlls"
    "cspell_ls"
    "css_variables"
    "csskit"
    "cssmodules_ls"
    "cucumber_language_server"
    "custom_elements_ls"
    "cypher_ls"
    "daedalus_ls"
    "dbt" # nixpkgs packages dbt-core 1.x, which does not include the dbt v2 LSP
    "dcmls"
    "debputy"
    "djls"
    "djlsp"
    "ds_pinyin_lsp"
    "ecsact"
    "ember"
    "esbonio"
    "expert"
    "facility_language_server"
    "fallow"
    "fennel_language_server"
    "flux_lsp"
    "foam_ls"
    "fsharp_language_server"
    "gdscript"
    "gdshader_lsp"
    "gh_actions_ls"
    "ghdl_ls"
    "ginko_ls"
    "gitlab_duo"
    "glasgow"
    "glint"
    "gn_language_server"
    "gnls"
    "gradle_ls"
    "grammarly"
    "graphql" # nodePackages.graphql-language-service-cli was removed in https://github.com/NixOS/nixpkgs/pull/382557
    "groovyls"
    "guile_ls"
    "hare_lsp"
    "haxe_language_server"
    "hdl_checker"
    "herb_ls"
    "hhvm"
    "hie"
    "hlasm"
    "home_assistant"
    "hoon_ls"
    "hydra_lsp"
    "hylo_ls"
    "janet_lsp"
    "jetls"
    "jls"
    "julials"
    "kakehashi"
    "kcl"
    "kdl_lsp"
    "kmp_lsp"
    "kotlin_lsp"
    "kulala_ls"
    "laravel_ls"
    "laravel_lsp"
    "lean3ls"
    "lelwel_ls"
    "ltex" # ltex-ls was archived upstream and removed from nixpkgs
    "lwc_ls"
    "m68k"
    "marko-js"
    "mdx_analyzer"
    "mm0_ls"
    "mojo"
    "motoko_lsp"
    "move_analyzer"
    "ms_terraform_lsp"
    "msbuild_project_tools_server"
    "mutt_ls"
    "nelua_lsp"
    "nextflow_ls"
    "nlpplus_ls"
    "nomad_lsp"
    "ntt"
    "nxls"
    "opencl_ls"
    "openscad_ls"
    "oso"
    "pact_ls"
    "pasls"
    "pbls"
    "perl_lsp"
    "perlls"
    "php_lsp"
    "phptools"
    "pico8_ls"
    "please"
    "pli"
    "pony_language_server"
    "poryscript_pls"
    "powershell_es"
    "prolog_ls"
    "prosemd_lsp"
    "pug"
    "puppet"
    "purescriptls"
    "pyre"
    "pytest_language_server"
    "r_language_server"
    "racket_langserver"
    "raku_navigator"
    "reason_ls"
    "remark_ls"
    "rnix"
    "robotcode"
    "robotframework_ls"
    "roc_ls"
    "rome"
    "rpmspec"
    "ruff_lsp" # deprecated and removed from nixpkgs
    "rust_glancer"
    "salt_ls"
    "scilab_ls" # scilab-bin only wraps scilab-cli on Linux, not Darwin
    "scry" # deprecated and removed from nixpkgs
    "selene3p_ls"
    "shuck"
    "sixtyfps"
    "slang_server"
    "slangd"
    "smarty_ls"
    "smithy_ls"
    "snakeskin_ls"
    "snyk_ls"
    "solang"
    "solidity"
    "solidity_ls"
    "solidity_ls_nomicfoundation"
    "somesass_ls"
    "sorbet"
    "spade_ls"
    "spyglassmc_language_server"
    "sqlls"
    "stan_ls"
    "steep"
    "stimulus_ls"
    "stylua3p_ls"
    "svlangserver"
    "symfony_lsp"
    "sysml_lsp"
    "tabby_ml"
    "termux_language_server"
    "terragrunt_ls"
    "theme_check"
    "tsp_server"
    "tsrs"
    "turbo_ls"
    "turtle_ls"
    "tvm_ffi_navigator"
    "twiggy_language_server"
    # typst-lsp has been removed from nixpkgs as the project is archived
    "typst_lsp"
    "ungrammar_languageserver"
    "unison" # Unison is packaged, but the lsp is not managed by neovim
    "unocss"
    "uvls"
    "v_analyzer"
    "vespa_ls"
    "vimdoc_ls"
    "visualforce_ls"
    # coqPackages.vscoq-language-server is unavailable since the bump to coq 9.0: https://github.com/NixOS/nixpkgs/pull/389454
    "vscoqtop"
    "wc_language_server"
    "wolfram_lsp"
    "yang_lsp"
    "yls"
    "ziggy"
    "ziggy_schema"
    # keep-sorted end
  ];

  serverArgs = {
    # keep-sorted start block=yes newline_separated=yes
    gopls = {
      description = "gopls is the official language server for Go.";
      config = {
        extraDescription = ''
          Server settings belong under `settings.gopls` and are described in the [gopls settings documentation](https://go.dev/gopls/settings).
        '';
        example = {
          settings.gopls.gofumpt = true;
        };
      };
    };

    nixd = {
      description = "nixd is a Nix language server based on Nix libraries.";
      config = {
        extraDescription = ''
          Configuration options are described in the [nixd configuration documentation](https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md).

          Replace `hostname` in the example with the relevant `nixosConfigurations` output name.
        '';
        example = {
          settings.nixd.options.nixos.expr =
            "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.hostname.options";
        };
      };
    };

    rust_analyzer = {
      description = "rust-analyzer is a language server that provides IDE functionality for Rust.";
      config = {
        extraDescription = ''
          Server settings belong under `settings."rust-analyzer"` and are described in the [rust-analyzer configuration documentation](https://rust-analyzer.github.io/book/configuration.html).
        '';
        example = {
          settings."rust-analyzer".check.command = "clippy";
        };
      };
    };

    terraformls = {
      description = "Terraform Language Server provides language features for Terraform configuration.";
      config = {
        extraDescription = ''
          Terraform Language Server reads static configuration from `init_options`; `settings` is not supported. See the [Terraform Language Server settings documentation](https://github.com/hashicorp/terraform-ls/blob/main/docs/SETTINGS.md).
        '';
        example = {
          init_options = {
            ignoreSingleFileWarning = true;
            indexing.ignoreDirectoryNames = [ ".direnv" ];
          };
        };
      };
    };

    tinymist = {
      description = "[Tinymist](https://myriad-dreamin.github.io/tinymist/) is a language server for the typesetting system [Typst](https://typst.app/docs/). This language server works well with the plugin [typst-preview](https://nix-community.github.io/nixvim/plugins/typst-preview/index.html), enabled by `plugins.typst-preview.enable = true;`";
      config = {
        extraDescription = ''
          Configuration options are described in the [Tinymist documentation](https://myriad-dreamin.github.io/tinymist/config/neovim.html) with some examples [for Neovim](https://myriad-dreamin.github.io/tinymist/frontend/neovim.html#label-Configuration/). Note the extra nesting level with `setting`.
        '';
        example = {
          settings = {
            formatterMode = "typstyle";
            formatterProseWrap = true;
          };
        };
      };
    };

    yamlls = {
      description = "YAML Language Server provides validation, completion, formatting, and schema-based intelligence for YAML.";
      config = {
        extraDescription = ''
          Configuration options are described in the [YAML Language Server settings documentation](https://github.com/redhat-developer/yaml-language-server#language-server-settings).
        '';
        example = {
          settings.yaml.schemas = {
            "https://json.schemastore.org/github-workflow.json" = "/.github/workflows/*";
          };
        };
      };
    };

    zuban = {
      description = ''
        Zuban is a language server and linter for Python written in Rust.
        Zuban needs access to the correct python environment and has a complex way of finding it. If you define a Python environment in a `mkShell` (e.g. used by `nix-shell`, `nix shell` or `nix develop`), it is used if Zuban finds no other environment. It primarily searches for venvs in typical directories in the project. To make sure that the correct one is used, reference the nix-created in the `shellHook` in one of the following ways. Fortunately they are not Zuban-specific:
        ```
        pkgs.mkShell {
          packages = [ (pkgs.python3.withPackages (ps: with ps; [ numpy ])) ];
          shellHook = "ln -sfn $(which python3 | sed 's|/bin/python3||') .venv";
        }
        ```
        ```
        let
          pythonEnv = python.withPackages ( python-pkgs: with python-pkgs; [ numpy ] );
        in
        pkgs.mkShell {
          packages = with pkgs; [ pythonEnv ];
          shellHook = " ln -snf ''${pythonEnv} .venv ";
        }
        ```
        Zuban also uses the environment variable `$VIRTUAL_ENV` but with a lower priority than virtual environments found in the project directory. Therefore the shellHook in the second variant can be replaced by
        `shellHook = " export VIRTUAL_ENV=''${pythonEnv} " as long as there are no Python virtual environments in the project directory.

        Another possible `shellHook` directly supplies the Python packages in the `PYTHONPATH`:
        `export PYTHONPATH="''${pythonEnv}/''${pythonEnv.sitePackages}:$PYTHONPATH"`
      '';
      config = {
        extraDescription = ''
          As described in the [documentation](https://docs.zubanls.com/en/latest/usage.html#configuration) Zuban is configured in the mypy or `pyproject.toml` configuration file of the project, not globally.
        '';
        example = { };
      };
    };
    # keep-sorted end
  };

  packages = {
    # keep-sorted start block=yes newline_separated=no
    aiken = "aiken";
    air = "air-formatter";
    angularls = "angular-language-server";
    arduino_language_server = "arduino-language-server";
    asm_lsp = "asm-lsp";
    ast_grep = "ast-grep";
    astro = "astro-language-server";
    atlas = "atlas";
    atopile = "atopile";
    autocorrect = "autocorrect";
    autotools_ls = "autotools-language-server";
    badness = "badness";
    ballerina = "ballerina";
    basedpyright = "basedpyright";
    bashls = "bash-language-server";
    beancount = "beancount-language-server";
    biome = "biome";
    bitbake_language_server = "bitbake-language-server";
    blueprint_ls = "blueprint-compiler";
    buck2 = "buck2";
    buf_ls = "buf";
    c3_lsp = "c3-lsp";
    ccls = "ccls";
    clangd = "clang-tools";
    clojure_lsp = "clojure-lsp";
    cmake = "cmake-language-server";
    codebook = "codebook";
    cook = "cook-cli";
    copilot = "copilot-language-server";
    crystalline = "crystalline";
    csharp_ls = "csharp-ls";
    cssls = "vscode-langservers-extracted";
    ctags_lsp = "ctags-lsp";
    cue = "cue";
    dafny = "dafny";
    dagger = "cuelsp";
    dartls = "dart";
    denols = "deno";
    dexter = "dexter";
    dhall_lsp_server = "dhall-lsp-server";
    diagnosticls = "diagnostic-languageserver";
    digestif = [
      "lua54Packages"
      "digestif"
    ];
    djlint = "djlint";
    docker_compose_language_service = "docker-compose-language-service";
    docker_language_server = "docker-language-server";
    dockerls = "dockerfile-language-server";
    dolmenls = [
      "ocamlPackages"
      "dolmen_lsp"
    ];
    dotls = "dot-language-server";
    dprint = "dprint";
    dts_lsp = "dts-lsp";
    earthlyls = "earthlyls";
    efm = "efm-langserver";
    elixirls = "elixir-ls";
    elmls = [
      "elmPackages"
      "elm-language-server"
    ];
    elp = "erlang-language-platform";
    emmet_language_server = "emmet-language-server";
    emmet_ls = "emmet-ls";
    emmylua_ls = "emmylua-ls";
    erg_language_server = "erg";
    eslint = "vscode-langservers-extracted";
    fennel_ls = "fennel-ls";
    fish_lsp = "fish-lsp";
    flow = "flow";
    fortitude = "fortitude";
    fortls = "fortls";
    fsautocomplete = "fsautocomplete";
    fstar = "fstar";
    futhark_lsp = "futhark";
    ghcide = [
      "haskellPackages"
      "ghcide"
    ];
    gitlab_ci_ls = "gitlab-ci-ls";
    gleam = "gleam";
    glsl_analyzer = "glsl_analyzer";
    glslls = "glslls";
    golangci_lint_ls = "golangci-lint-langserver";
    gopls = "gopls";
    graphql = "graphql-language-service-cli";
    harper_ls = "harper";
    helm_ls = "helm-ls";
    hls = "haskell-language-server";
    html = "vscode-langservers-extracted";
    htmx = "htmx-lsp";
    hyprls = "hyprls";
    idris2_lsp = [
      "idris2Packages"
      "idris2Lsp"
    ];
    intelephense = "intelephense";
    java_language_server = "java-language-server";
    jdtls = "jdt-language-server";
    jedi_language_server = [
      "python3Packages"
      "jedi-language-server"
    ];
    jinja_lsp = "jinja-lsp";
    jqls = "jq-lsp";
    jsonls = "vscode-langservers-extracted";
    jsonnet_ls = "jsonnet-language-server";
    just = "just-lsp";
    kconfig_lsp = "kconfig-lsp";
    koka = "koka";
    kotlin_language_server = "kotlin-language-server";
    lean3ls = "lean4";
    lemminx = "lemminx";
    lexical = "lexical";
    lsp_ai = "lsp-ai";
    ltex_plus = "ltex-ls-plus";
    lua_ls = "lua-language-server";
    luau_lsp = "luau-lsp";
    markdown_oxide = "markdown-oxide";
    marksman = "marksman";
    matlab_ls = "matlab-language-server";
    mesonlsp = "mesonlsp";
    metals = "metals";
    microcad_lsp = "microcad";
    millet = "millet";
    mint = "mint";
    mise = "mise";
    mlir_lsp_server = [
      "llvmPackages"
      "mlir"
    ];
    mlir_pdll_lsp_server = [
      "llvmPackages"
      "mlir"
    ];
    mpls = "mpls";
    muon = "muon";
    neocmake = "neocmakelsp";
    nextls = "next-ls";
    nginx_language_server = "nginx-language-server";
    nickel_ls = "nls";
    nil_ls = "nil";
    nim_langserver = "nimlangserver";
    nimls = "nimlsp";
    nixd = "nixd";
    nushell = "nushell";
    ocamllsp = [
      "ocamlPackages"
      "ocaml-lsp"
    ];
    ols = "ols";
    omnisharp = "omnisharp-roslyn";
    openscad_lsp = "openscad-lsp";
    oxfmt = "oxfmt";
    oxlint = "oxlint";
    panache = "panache";
    perlnavigator = "perlnavigator";
    perlpls = [
      "perlPackages"
      "PLS"
    ];
    pest_ls = "pest-ide-tools";
    phan = [
      "phpPackages"
      "phan"
    ];
    phpactor = "phpactor";
    phpantom_lsp = "phpantom-lsp";
    pkl = "pkl-lsp";
    pony_lsp = "ponyc";
    postgres_lsp = "postgres-language-server";
    prismals = "prisma-language-server";
    protols = "protols";
    psalm = [
      "phpPackages"
      "psalm"
    ];
    pylsp = [
      "python3Packages"
      "python-lsp-server"
    ];
    pylyzer = "pylyzer";
    pyrefly = "pyrefly";
    pyright = "pyright";
    qmlls = [
      "kdePackages"
      "qtdeclarative"
    ];
    quick_lint_js = "quick-lint-js";
    regal = "regal";
    regols = "regols";
    rescriptls = "rescript-language-server";
    roslyn_ls = "roslyn-ls";
    rubocop = "rubocop";
    ruby_lsp = "ruby-lsp";
    ruff = "ruff";
    rumdl = "rumdl";
    rune_languageserver = "rune-languageserver";
    rust_analyzer = "rust-analyzer";
    scheme_langserver = [
      "akkuPackages"
      "scheme-langserver"
    ];
    serve_d = "serve-d";
    shopify_theme_ls = "shopify-cli";
    slint_lsp = "slint-lsp";
    solargraph = [
      "rubyPackages"
      "solargraph"
    ];
    solc = "solc";
    sourcekit = "sourcekit-lsp";
    spectral = "spectral-language-server";
    sqls = "sqls";
    sqruff = "sqruff";
    standardrb = [
      "rubyPackages"
      "standard"
    ];
    starlark_rust = "starlark-rust";
    starpls = "starpls";
    statix = "statix";
    stylelint_lsp = "stylelint-lsp";
    stylua = "stylua";
    superhtml = "superhtml";
    svelte = "svelte-language-server";
    svls = "svls";
    swift_mesonls = "mesonlsp";
    syntax_tree = [
      "rubyPackages"
      "syntax_tree"
    ];
    systemd_ls = "systemd-language-server";
    systemd_lsp = "systemd-lsp";
    tailwindcss = "tailwindcss-language-server";
    taplo = "taplo";
    tblgen_lsp_server = [
      "llvmPackages"
      "mlir"
    ];
    tclsp = "tclint";
    teal_ls = [
      "luaPackages"
      "teal-language-server"
    ];
    templ = "templ";
    terraform_lsp = "terraform-lsp";
    terraformls = "terraform-ls";
    texlab = "texlab";
    textlsp = "textlsp";
    tflint = "tflint";
    thriftls = "thrift-ls";
    tilt_ls = "tilt";
    tinymist = "tinymist";
    tofu_ls = "tofu-ls";
    tombi = "tombi";
    ts_ls = "typescript-language-server";
    ts_query_ls = "ts_query_ls";
    tsc = "typescript_7";
    tsgo = "typescript-go";
    ttags = "ttags";
    ty = "ty";
    typeprof = "ruby";
    typos_lsp = "typos-lsp";
    uiua = "uiua";
    vacuum = "vacuum-go";
    vala_ls = "vala-language-server";
    vale_ls = "vale-ls";
    vectorcode_server = "vectorcode";
    verible = "verible";
    veridian = "veridian";
    veryl_ls = "veryl";
    vhdl_ls = "vhdl-ls";
    vimls = "vim-language-server";
    vls = "vlang";
    volar = "vue-language-server";
    vsrocq = [
      "rocqPackages"
      "vsrocq-language-server"
    ];
    vtsls = "vtsls";
    vue_ls = "vue-language-server";
    wasm_language_tools = "wasm-language-tools";
    wgsl_analyzer = "wgsl-analyzer";
    yamlls = "yaml-language-server"; # Not available in coq 9.0: https://github.com/NixOS/nixpkgs/pull/389454
    zizmor = "zizmor";
    zk = "zk";
    zls = "zls";
    zuban = "zuban";
    # keep-sorted end
  };
}
