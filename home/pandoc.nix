{ pkgs, ... }:
let
  # TeX Live for `--pdf-engine=xelatex|lualatex`. `texliveMedium` already
  # ships xetex/luatex; the extra packages add CJK support (ctex/xeCJK + fonts)
  # and the common "latexextra" packages (xurl, upquote, svg, ...).
  # Swap in `texliveFull` if a document needs more.
  texlive = pkgs.texliveMedium.withPackages (
    ps: with ps; [
      collection-langchinese
      collection-latexextra
    ]
  );
in
{
  home.packages = with pkgs; [
    pandoc
    typst # default PDF engine, see `pandoc -d defaults`

    texlive # LaTeX PDF engine

    # Figure/table/equation/section cross-references, enabled in defaults.
    # dontCheck: upstream's markdown fixtures lag behind pandoc 3.11, while
    # the filter itself works fine.
    (haskell.lib.dontCheck haskellPackages.pandoc-crossref)

    # `!include` support inside code blocks.
    pandoc-include

    # Collection of lua-filters, exposed as $PANDOC_LUA_FILTERS.
    pandoc-lua-filters

    # Static CJK serif with proper Regular/Bold faces for Typst output.
    # (Typst picks the ExtraLight face of Noto CJK's variable .ttc.)
    source-han-serif
  ];

  home.sessionVariables.PANDOC_LUA_FILTERS = "${pkgs.pandoc-lua-filters}/share/pandoc/filters";

  # `pandoc -d NAME` looks for NAME.yaml in $XDG_DATA_HOME/pandoc/defaults/.
  #
  # Typst (default): fast, no LaTeX needed; Source Han Serif covers
  # Latin + CJK in one family.
  #   pandoc -d defaults doc.md -o doc.pdf
  #
  # Citations: add `--citeproc` and bibliography metadata, e.g.
  #   ---
  #   bibliography: refs.bib
  #   ---
  xdg.dataFile."pandoc/defaults/defaults.yaml".text = ''
    standalone: true
    pdf-engine: typst
    filters:
      - pandoc-crossref
    variables:
      # Typst wants a bare ISO 639 code plus a separate region.
      lang: zh
      region: CN
      mainfont: Source Han Serif SC
      codefont: JetBrainsMono NF
  '';

  # LaTeX alternative: `pandoc -d latex doc.md -o doc.pdf`.
  xdg.dataFile."pandoc/defaults/latex.yaml".text = ''
    standalone: true
    pdf-engine: xelatex
    filters:
      - pandoc-crossref
    variables:
      lang: zh-CN
      # TeX Gyre + Fandol ship with TeX Live and embed cleanly with
      # xdvipdfmx (Noto CJK's variable .ttc breaks it: "Invalid TTC index").
      mainfont: TeX Gyre Termes
      CJKmainfont: FandolSong
      sansfont: TeX Gyre Heros
      CJKsansfont: FandolHei
      monofont: JetBrainsMono NF
      CJKmonofont: FandolSong
      geometry:
        - margin=2.5cm
  '';
}
