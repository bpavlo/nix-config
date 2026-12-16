{ ... }:

let
  oksolar = import ../../../lib/palettes/oksolar.nix;
in
{
  programs.helix = {
    enable = true;
    defaultEditor = false;

    settings.theme = "oksolar_dark";

    themes.oksolar_dark = {
      inherits = "solarized_dark";
      palette = oksolar // {
        base025 = "#03323e";
        base0175 = "#1b434f";
        base015 = "#31525c";
      };
    };
  };
}
