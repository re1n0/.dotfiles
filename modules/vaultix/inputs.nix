{inputs, ...}: {
  flake-file.inputs.vaultix = {
    type = "github";
    owner = "milieuim";
    repo = "vaultix";
  };

  flake.nixosModules.vaultix = inputs.vaultix.nixosModules.default;
}
