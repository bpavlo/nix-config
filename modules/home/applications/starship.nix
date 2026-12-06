{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    enableZshIntegration = true;
    extraPackages = [ pkgs.jj-starship ];
    settings = {
      format = lib.concatStrings [
        "$directory"
        "\${custom.jj}"
        # "$git_branch"
        "$character"
        "$aws"
      ];
      custom.jj = {
        when = "jj-starship detect";
        shell = [ "jj-starship" ];
        format = "$output ";
      };
      git_branch = {
        disabled = true;
        style = "bold yellow";
      };
      aws = {
        format = "on [($profile )($region )($duration)]($style) ";
      };
    };
  };
}
