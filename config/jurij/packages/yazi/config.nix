{ pkgs, ... }:
{
  programs.yazi.plugins.smart-enter = pkgs.yaziPlugins.smart-enter;
  programs.yazi.keymap.mgr.prepend_keymap = [
    { on = "n"; run = "leave"; }
    { on = "e"; run = "arrow 1"; }
    { on = "i"; run = "arrow -1"; }
    { on = "o"; run = "plugin smart-enter"; }
  ];
  programs.yazi.settings.opener.edit = [
    { run = "nvim %s";
      desc = "Edit";
      block = true;
      for = "unix";
    }
  ];
}
