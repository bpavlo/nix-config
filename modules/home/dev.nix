{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.home.dev;
in
{
  options.modules.home.dev.enable =
    lib.mkEnableOption "development tooling (languages, LSPs, formatters, IaC, cloud)";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      # Keyboard
      vial
      # Tmux
      tmux

      # GUI FM
      nautilus

      # Languages
      python312
      nodejs_24
      lua
      go

      # LSPs
      bash-language-server
      docker-language-server
      fish-lsp
      gopls
      helm-ls
      lua-language-server
      nil
      ruff
      tinymist
      ty
      yaml-language-server

      # Formatters
      nixfmt
      shfmt

      # General dev tools
      gh
      glab
      lazygit
      pre-commit
      treefmt
      ruff
      isort
      uv
      stylua
      tree-sitter
      postgresql_18
      trivy
      tpi

      # IaC
      packer
      tenv
      terraform-docs
      terraformer
      tflint
      terraform-ls

      # Cloud
      aws-vault
      awscli2
      google-cloud-sdk
      stable.ssm-session-manager-plugin
    ];
  };
}
