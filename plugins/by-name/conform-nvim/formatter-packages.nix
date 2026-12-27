{
  pkgs,
  ...
}:
with pkgs;
let
  states = {
    broken = _package: "broken";
    darwinOnly = p: if stdenv.hostPlatform.isDarwin then p else "Darwin only";
    linuxOnly = p: if stdenv.hostPlatform.isLinux then p else "Linux only";
    unpackaged = "unpackaged";
  };
in
{
  inherit states;
  formatter-packages = {
    # keep-sorted start block=yes newline_separated=no
    format-queries = null; # Uses neovim itself
    init = null; # Internal thingamajig
    injected = null; # Internal formatter
    trim_newlines = null; # Conform native formatter
    trim_whitespace = null; # Conform native formatter
    # keep-sorted end

    # keep-sorted start block=yes newline_separated=no
    auto_optional = states.unpackaged;
    bake = states.unpackaged;
    blue = states.unpackaged;
    bpfmt = states.unpackaged;
    bsfmt = states.unpackaged;
    caramel_fmt = states.unpackaged;
    crlfmt = states.unpackaged;
    darker = states.unpackaged;
    dcm_fix = states.unpackaged;
    dcm_format = states.unpackaged;
    easy-coding-standard = states.unpackaged;
    ghokin = states.unpackaged;
    gluon_fmt = states.unpackaged;
    grain_format = states.unpackaged;
    imba_fmt = states.unpackaged;
    jack-format = states.unpackaged;
    janet-format = states.unpackaged;
    liquidsoap-prettier = states.unpackaged;
    llf = states.unpackaged;
    markdownfmt = states.unpackaged;
    mdslw = states.unpackaged;
    mojo_format = states.unpackaged;
    nomad_fmt = states.unpackaged;
    npm-groovy-lint = states.unpackaged;
    packer_fmt = states.unpackaged;
    palantir-java-format = states.unpackaged;
    pangu = states.unpackaged;
    perlimports = states.unpackaged;
    pint = states.unpackaged;
    purs-tidy = states.unpackaged;
    pycln = states.unpackaged;
    pyink = states.unpackaged;
    pymarkdownlnt = states.unpackaged;
    reformat-gherkin = states.unpackaged;
    rescript-format = states.unpackaged;
    runic = states.unpackaged;
    spotless_gradle = states.unpackaged;
    spotless_maven = states.unpackaged;
    standard-clj = states.unpackaged;
    standardjs = states.unpackaged;
    tlint = states.unpackaged;
    twig-cs-fixer = states.unpackaged;
    typstfmt = states.unpackaged;
    vsg = states.unpackaged;
    ziggy = states.unpackaged;
    ziggy_schema = states.unpackaged;
    zsort = states.unpackaged;
    # keep-sorted end

    # keep-sorted start block=yes newline_separated=no
    awk = gawk;
    bean-format = beancount;
    biome-check = biome;
    biome-organize-imports = biome;
    cabal_fmt = haskellPackages.cabal-fmt;
    clang-format = clang-tools;
    clang_format = clang-tools;
    # FIXME: 2026-12-25 cmake-format fails pythonMetadataCheckPhase (NixOS/nixpkgs#607189)
    cmake_format = states.broken cmake-format;
    css_beautify = js-beautify;
    cue_fmt = cue;
    dart_format = dart;
    deno_fmt = deno;
    dioxus = dioxus-cli;
    # FIXME: 2026-01-23 docstrfmt test failure in nixpkgs
    docstrfmt = states.broken python313Packages.docstrfmt;
    elm_format = elmPackages.elm-format;
    erb_format = rubyPackages.erb-formatter;
    fish_indent = fishMinimal;
    forge_fmt = foundry;
    format-dune-file = dune_3;
    gdformat = gdtoolkit_4;
    gofmt = go;
    goimports = gotools;
    hcl = hclfmt;
    # FIXME: 2025-10-08 build failure (haskellPackages.hindent)
    hindent = states.broken haskellPackages.hindent;
    # FIXME: 2026-12-25 hledger-fmt fails cargoInstallHook (missing assets/example.1)
    hledger-fmt = states.broken hledger-fmt;
    html_beautify = js-beautify;
    hurlfmt = hurl;
    inherit (ocamlPackages) ocp-indent;
    inherit (php84Packages) phpinsights;
    inherit (python313Packages)
      autopep8
      docformatter
      python-ly
      reorder-python-imports
      sqlfmt
      pyproject-parser
      ;
    inherit (rubyPackages)
      htmlbeautifier
      syntax_tree
      ;
    inherit (texlive.pkgs) latexindent;
    inherit
      findent
      markdown-toc
      ;
    js_beautify = js-beautify;
    json_repair = json-repair;
    jsonnetfmt = jsonnet;
    lua-format = luaformatter;
    mago_format = mago;
    mago_lint = mago;
    markdownlint = markdownlint-cli;
    mh_style = python3Packages.miss-hit;
    mix = beamMinimal28Packages.elixir;
    nginxfmt = nginx-config-formatter;
    nimpretty = nim;
    nixpkgs_fmt = nixpkgs-fmt;
    odinfmt = ols;
    # TODO: added 2026-02-08 broken on darwin
    opa_fmt = states.linuxOnly open-policy-agent;
    perltidy = perlPackages.PerlTidy;
    pg_format = pgformatter;
    php_cs_fixer = php83Packages.php-cs-fixer;
    phpcbf = php84Packages.php-codesniffer;
    prolog = swi-prolog;
    pyproject-fmt = python313Packages.pyproject-parser;
    qmlformat = qt6Packages.qtdeclarative;
    # TODO: added 2026-02-08 marked unsupported on darwin
    racketfmt = states.linuxOnly racket;
    roc = states.linuxOnly roc;
    ruff_fix = ruff;
    ruff_format = ruff;
    ruff_organize_imports = ruff;
    sql_formatter = sql-formatter;
    squeeze_blanks = coreutils;
    standardrb = rubyPackages.standard;
    styler = R;
    swift = states.darwinOnly swift;
    swift_format = states.darwinOnly swift-format;
    swiftformat = states.darwinOnly swiftformat;
    swiftlint = states.darwinOnly swiftlint;
    tclfmt = tclint;
    terraform_fmt = tenv;
    terragrunt_hclfmt = terragrunt;
    tofu_fmt = opentofu;
    v = vlang;
    xmlformatter = xmlformat;
    xmllint = libxml2;
    xq = xq-xml;
    zigfmt = zig;
    # keep-sorted end
  };
}
