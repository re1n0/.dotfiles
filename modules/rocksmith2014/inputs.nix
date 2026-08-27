{inputs, ...}: {
  flake-file.inputs = {
    rocksmith2014 = {
      type = "github";
      owner = "re1n0";
      repo = "nixos-rocksmith";
      ref = "release";
    };
  };

  flake.nixosModules.rocksmith2014-patch = inputs.rocksmith2014.nixosModules.default;
}
