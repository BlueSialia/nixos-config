{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        addKeysToAgent = "no";
        forwardAgent = false;
        hashKnownHosts = false;
        identityAgent = "~/.bitwarden-ssh-agent.sock";
      };
    };
  };
}
