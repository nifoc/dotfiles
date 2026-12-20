{ lib, ... }:

{
  flake-file.inputs = {
    agenix = {
      url = lib.mkForce "github:ryantm/agenix/feature/post-quantum-age";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    deploy-rs.inputs = {
      nixpkgs.follows = "nixpkgs";
    };

    direnv-instant.inputs = {
      nixpkgs.follows = "nixpkgs";
      flake-parts.follows = "flake-parts";
    };

    disko.inputs = {
      nixpkgs.follows = "nixpkgs";
    };

    git-hooks.inputs = {
      nixpkgs.follows = "nixpkgs";
    };

    nifoc-overlay.inputs = {
      nixpkgs.follows = "nixpkgs";
      flake-parts.follows = "flake-parts";
    };

    niks3.inputs = {
      nixpkgs.follows = "nixpkgs";
    };

    run0-sudo-shim.inputs = {
      nixpkgs.follows = "nixpkgs";
      treefmt-nix.follows = "treefmt-nix";
    };

    treefmt-nix.inputs = {
      nixpkgs.follows = "nixpkgs";
    };

    unifi-os-server.inputs = {
      nixpkgs.follows = "nixpkgs";
    };
  };
}
