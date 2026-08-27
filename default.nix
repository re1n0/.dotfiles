let
  mkOutputs = {
    tackOverrides ? {},
    flakeSelf ? null,
  }: let
    rawInputs = (import ./.tack) {overrides = tackOverrides;};
    inputs =
      rawInputs
      // {
        self = self';
      };
    self' =
      outputs
      // {
        inherit inputs;
        outPath =
          if flakeSelf != null
          then flakeSelf.outPath
          else ./.;
      };
    lib = rawInputs.nixpkgs.lib;
    mkTarget = import ./lib/mkTarget.nix {inherit lib;};
    outputs =
      rawInputs.flake-parts.lib.mkFlake {
        inherit inputs;
        specialArgs = {inherit mkTarget;};
      } (rawInputs.import-tree [
        ./flake-modules
        ./modules
      ]);
  in
    outputs;
in {
  __functor = _: mkOutputs;
}
