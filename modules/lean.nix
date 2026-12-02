toplevel@{
  inputs,
  forEachSupportedSystem,
  lib,
  ...
}:
let
in
{
  packages = forEachSupportedSystem (
    {
      system,
      pkgs,
      pkgs-unstable,
      ...
    }:
    {

      lean-meta = (
        pkgs.symlinkJoin {
          name = "";
          paths = [

            # https://github.com/wvhulle/pretty-lean/blob/84c8a180d872c376bdab1b280b36669883f2a5be/flake.nix#L243-L247
            inputs.pretty-lean4.packages.${system}.lean
            inputs.pretty-lean4.packages.${system}.lake
            inputs.pretty-lean4.packages.${system}.leanc
            inputs.pretty-lean4.packages.${system}.leanchecker
            inputs.pretty-lean4.packages.${system}.leanmake

          ];
          postBuild = ''
          '';
        }
      );

    }
  );
}
