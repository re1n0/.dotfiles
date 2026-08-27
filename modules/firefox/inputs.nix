{inputs, ...}: {
  flake-file.inputs = {
    firefox-addons = {
      type = "sourcehut";
      owner = "~rycee";
      repo = "nur-expressions";
      dir = "pkgs/firefox-addons";
    };
    glide = {
      type = "github";
      owner = "glide-browser";
      repo = "glide.nix";
    };
  };

  flake.homeManagerModules.glide = inputs.glide.homeModules.default;
}
