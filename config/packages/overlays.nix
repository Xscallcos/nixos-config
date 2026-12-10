{... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      breakpad = prev.breakpad.override {
        stdenv = prev.gcc14Stdenv;
      };
    })
  ];
}
