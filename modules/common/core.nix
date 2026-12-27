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

  programs.tmux = {
    enable = true;
    clock24 = true;
    historyLimit = 50000;
    terminal = "tmux-256color";
    extraConfig = ''
      set -g status-position top
      set -as terminal-features ",xterm-ghostty:RGB"
    '';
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
