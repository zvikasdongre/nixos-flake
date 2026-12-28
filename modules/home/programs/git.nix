{
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Vikas Dongre";
      user.email = "zvikasdongre@gmail.com";
      init.defaultBranch = "main";
    };
  };
}
