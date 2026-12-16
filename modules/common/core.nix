{ pkgs, ... }:

{
  programs.fish.enable = true;

  programs.nh.enable = true;

  security.sudo-rs.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  environment.systemPackages = with pkgs; [
    git
    neovim
    lsof
    curl
    wget
    jq
    gnumake
    gcc
  ];
}
