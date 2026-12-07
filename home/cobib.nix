{ inputs, pkgs, ... }: 
let
  pyPkgs = pkgs.python3Packages;

  bibtexparser-v2 = pyPkgs.buildPythonPackage {
    pname = "bibtexparser";
    version = "2.1.0";
    pyproject = true;
    src = inputs.bibtexparser-v2-src;
    build-system = [ pyPkgs.setuptools ];
    dependencies = [ pyPkgs.pylatexenc ];
    doCheck = false;
  };

  cobib = pyPkgs.buildPythonApplication {
    pname = "cobib";
    version = "6.0.3";
    pyproject = true;
    src = inputs.cobib-src;

    env.SETUPTOOLS_SCM_PRETEND_VERSION = "6.0.3";

    build-system = with pyPkgs; [
      setuptools
      setuptools-scm
      wheel
    ];

    dependencies = with pyPkgs; [
      beautifulsoup4
      bibtexparser-v2
      lxml
      natsort
      pylatexenc
      requests
      rich
      ruamel-yaml
      text-unidecode
      textual
      typing-extensions
    ];

    doCheck = false;
  };
in
{
  home.packages = [ cobib ];

  xdg.configFile."cobib/config.py".text = ''
    from cobib.config import config

    # Git tracking
    config.database.git = True

    # Paper PDF save directory
    config.utils.file_downloader.default_location = "~/Documents/Papers"

    # Markdown for notes, and neovim
    config.commands.note.default_filetype = "md"
    config.commands.edit.editor = "nvim"

    # use xdg-open to open PDFs
    config.commands.open.command = "xdg-open"

    # globally set shorter aliase
    config.database.format.label_default = (
      "{unidecode(author[0].last).lower() if 'author' in locals() else unidecode(label).lower()}"
      "{year if 'year' in locals() else str()}"
    )
  '';
}
