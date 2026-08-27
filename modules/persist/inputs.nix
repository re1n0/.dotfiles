{inputs, ...}: {
  flake-file.inputs.impermanence = {
    type = "github";
    owner = "nix-community";
    repo = "impermanence";
    omitInputs = [
      "home-manager"
      "nixpkgs"
    ];
  };

  flake.nixosModules.impermanence = inputs.impermanence.nixosModules.impermanence;
  flake.homeManagerModules.impermanence = inputs.impermanence.homeManagerModules.impermanence;
}
