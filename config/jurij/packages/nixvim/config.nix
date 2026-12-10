{ ... }:
{
  programs.nixvim.globals.clipboard = "osc52";
  programs.nixvim.opts.clipboard = "unnamedplus";
  programs.nixvim.keymaps = [
    { mode = [ "n" "v" ]; key = "h"; action = "n"; options = { silent = true; desc = "h -> n"; }; }
    { mode = [ "n" "v" ]; key = "n"; action = "h"; options = { silent = true; desc = "n -> h"; }; }
    { mode = [ "n" "v" ]; key = "j"; action = "e"; options = { silent = true; desc = "j -> e"; }; }
    { mode = [ "n" "v" ]; key = "e"; action = "j"; options = { silent = true; desc = "e -> j"; }; }
    { mode = [ "n" "v" ]; key = "k"; action = "i"; options = { silent = true; desc = "k -> i"; }; }
    { mode = [ "n" "v" ]; key = "i"; action = "k"; options = { silent = true; desc = "i -> k"; }; }
    { mode = [ "n" "v" ]; key = "l"; action = "o"; options = { silent = true; desc = "l -> o"; }; }
    { mode = [ "n" "v" ]; key = "o"; action = "l"; options = { silent = true; desc = "o -> l"; }; }
  ];
}
