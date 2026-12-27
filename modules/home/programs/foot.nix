{
  ...
}:
{
  programs.foot = {
    enable = true;

    settings = {
      main = {
        include = "~/.config/foot/themes/noctalia";
        font = "JetBrainsMono Nerd Font:size=11";
      };

      scrollback = {
        multiplier = "4.0";
      };
    };
  };
}
