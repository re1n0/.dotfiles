{inputs, ...}: {
  flake-file.inputs = {
    xdp-termfilepickers = {
      type = "github";
      owner = "Guekka";
      repo = "xdg-desktop-portal-termfilepickers";
    };
  };

  flake.homeManagerModules.xdp-termfilepickers = inputs.xdp-termfilepickers.homeManagerModules.default;
}
