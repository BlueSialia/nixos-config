{
  programs.git = {
    enable = true;

    lfs.enable = true;

    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      rerere.enabled = true;
      core.editor = "nano";
      user = {
        name = "Jorge Domínguez Arnáez (BlueSialia)";
        email = "bluesialia@gmail.com";
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };
}
