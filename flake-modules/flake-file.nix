{
  config,
  lib,
  inputs,
  ...
}: {
  imports = [
    inputs.flake-file.flakeModules.tack
  ];

  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    flake-compat = {
      type = "github";
      owner = "NixOS";
      repo = "flake-compat";
      flake = false;
    };

    flake-file = {
      type = "github";
      owner = "denful";
      repo = "flake-file";
    };

    flake-parts = {
      type = "github";
      owner = "hercules-ci";
      repo = "flake-parts";
    };

    git-hooks = {
      type = "github";
      owner = "cachix";
      repo = "git-hooks.nix";
    };

    import-tree = {
      type = "github";
      owner = "denful";
      repo = "import-tree";
    };

    nixpkgs = {
      type = "github";
      owner = "nixos";
      repo = "nixpkgs";
      ref = "nixos-unstable";
    };

    systems = {
      type = "github";
      owner = "nix-systems";
      repo = "default-linux";
    };

    tack = {
      type = "github";
      owner = "manic-systems";
      repo = "tack";
    };
    # keep-sorted end
  };

  flake-file.tack = {
    package = pkgs: inputs.tack.packages.${pkgs.stdenv.hostPlatform.system}.default;

    shorturls = {
      sourcehut = "git+https://git.sr.ht/{path}";
    };

    allFollow = {
      # keep-sorted start
      flake-compat = "flake-compat";
      flake-parts = "flake-parts";
      git-hooks = "git-hooks";
      home-manager = "home-manager";
      nixpkgs = "nixpkgs";
      nixpkgs-lib = "nixpkgs";
      pre-commit-hooks = "git-hooks";
      systems = "systems";
      # keep-sorted end
    };
  };

  perSystem = {pkgs, ...}: {
    packages = {
      write-inputs = config.flake-file.apps.write-inputs pkgs;
      write-lock = config.flake-file.apps.write-lock pkgs;
      write-tack = config.flake-file.apps.write-tack pkgs;
    };
  };

  flake-file.formatter = pkgs: let
    treefmt = config.flake.formatter.${pkgs.stdenv.hostPlatform.system};
  in
    pkgs.writeShellApplication {
      name = "flake-file-fmt";
      runtimeInputs = [treefmt];
      text = ''
        ${lib.getExe treefmt} --no-cache --tree-root "$(dirname "$1")" "$@"
      '';
    };
}
