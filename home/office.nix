{ pkgs, ... }: {
  # LibreOffice: docx/xlsx/pptx editing and headless conversion to PDF:
  #   libreoffice --headless --convert-to pdf file.docx
  home.packages = with pkgs; [
    libreoffice-fresh
  ];
}
