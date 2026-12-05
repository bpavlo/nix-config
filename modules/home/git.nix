{
  config,
  lib,
  osConfig,
  vars,
  ...
}:

let
  host = osConfig.networking.hostName;
in
{
  programs.git = {
    enable = true;
    settings = {
      user.name = vars.fullName;
      user.email = vars.email;
      gpg.ssh.allowedSignersFile = "${config.xdg.configHome}/git/allowed_signers";
    };
    signing = {
      key = "key::${vars.hosts.${host}.signingPubkey}";
      signByDefault = true;
      format = "ssh";
    };
  };

  # Every host's key, so commits made on any machine verify on all of them.
  xdg.configFile."git/allowed_signers".text = lib.concatMapStrings (
    h: "${vars.email} ${h.signingPubkey}\n"
  ) (lib.attrValues vars.hosts);

  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = vars.fullName;
        email = vars.email;
      };
      signing = {
        behavior = "own";
        backend = "ssh";
        key = vars.hosts.${host}.signingPubkey;
        backends.ssh.allowed-signers = "${config.xdg.configHome}/git/allowed_signers";
      };
    };
  };
}
