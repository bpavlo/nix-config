{
  ...
}:
let
  colors = import ../../../lib/palettes/oksolar.nix;
in

{
  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      font-family = "FiraCode Nerd Font";
      font-size = 14;
      theme = "OKSolar Dark";
      window-padding-x = 10;
      window-padding-y = 10;
      gtk-single-instance = true;
      shell-integration-features = "ssh-env,ssh-terminfo";
      keybind = [
        "super+t=new_tab"
        "super+w=close_surface"
        "super+ctrl+w=close_tab"

        "super+c=copy_to_clipboard"
        "super+v=paste_from_clipboard"

        "super+alt+h=new_split:left"
        "super+alt+j=new_split:down"
        "super+alt+k=new_split:up"
        "super+alt+l=new_split:right"

        "super+ctrl+h=goto_split:left"
        "super+ctrl+j=goto_split:down"
        "super+ctrl+k=goto_split:up"
        "super+ctrl+l=goto_split:right"

        "super+ctrl+shift+h=resize_split:left,10"
        "super+ctrl+shift+j=resize_split:down,10"
        "super+ctrl+shift+k=resize_split:up,10"
        "super+ctrl+shift+l=resize_split:right,10"

        "super+alt+z=toggle_split_zoom"
        "super+alt+0=equalize_splits"
      ];
      window-decoration = "none";
    };
    themes."OKSolar Dark" = {
      palette = [
        "0=${colors.base02}" # black
        "1=${colors.red}"
        "2=${colors.green}"
        "3=${colors.yellow}"
        "4=${colors.blue}"
        "5=${colors.magenta}"
        "6=${colors.cyan}"
        "7=${colors.base2}" # white
        "8=${colors.base03}" # bright black
        "9=${colors.orange}" # bright red
        "10=${colors.base01}" # bright green
        "11=${colors.base00}" # bright yellow
        "12=${colors.base0}" # bright blue
        "13=${colors.violet}" # bright magenta
        "14=${colors.base1}" # bright cyan
        "15=${colors.base3}" # bright white
      ];
      background = colors.base03;
      foreground = colors.base0;
      cursor-color = colors.base1;
      cursor-text = colors.base03;
      selection-background = colors.base02;
      selection-foreground = colors.base1;
    };
  };
}
