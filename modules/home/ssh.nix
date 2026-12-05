{
  config,
  osConfig,
  vars,
  ...
}:

let
  host = osConfig.networking.hostName;
  bitwardenSock = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
  hostPubkey = ".ssh/id_ed25519_${host}.pub";
in
{
  home.sessionVariables.SSH_AUTH_SOCK = bitwardenSock;
  systemd.user.sessionVariables.SSH_AUTH_SOCK = bitwardenSock;

  home.file.${hostPubkey}.text = "${vars.hosts.${host}.signingPubkey}\n";

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*".identityAgent = bitwardenSock;

      "github.com" = {
        identityFile = "${config.home.homeDirectory}/${hostPubkey}";
        identitiesOnly = true;
      };
    };
  };

  services.ssh-agent.enable = false;
}
