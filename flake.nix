{
  description = "Develop PostgreSQL core and native extensions";

  nixConfig = {
    extra-substituters = [
      "https://nxpg.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nxpg.cachix.org-1:6HKVOmmG/ptPEogBAJ+zR6kRji5F4uHTNx7EGt7WBh0="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/26.05";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system);
    in
    {
      formatter = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in

        pkgs.nixfmt-tree

      );
      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          xpgPkgs = import ./nix/packages.nix { inherit pkgs; };
          ourPg = pkgs.callPackage ./nix/postgresql {
            inherit (pkgs)
              lib
              stdenv
              fetchurl
              makeWrapper
              callPackage
              ;
          };
        in
        xpgPkgs
        // {
          default = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_17;
          };

          xpg12 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_12;
          };
          xpg13 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_13;
          };
          xpg14 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_14;
          };
          xpg15 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_15;
          };
          xpg16 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_16;
          };
          xpg17 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_17;
          };
          xpg18 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_18;
          };
          xpg19 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_19;
          };
          xpg20 = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_20;
          };

          xpg12_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_12_cassert;
          };
          xpg13_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_13_cassert;
          };
          xpg14_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_14_cassert;
          };
          xpg15_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_15_cassert;
          };
          xpg16_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_16_cassert;
          };
          xpg17_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_17_cassert;
          };
          xpg18_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_18_cassert;
          };
          xpg19_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_19_cassert;
          };
          xpg20_cassert = import ./nix/xpg-shell.nix {
            pkgs = pkgs;
            postgres = ourPg.postgresql_20_cassert;
          };
        }
      );

      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          xpgPkgs = import ./nix/packages.nix { inherit pkgs; };
        in
        xpgPkgs
        // {
          default = xpgPkgs.xpg17;

          xpg12 = xpgPkgs.xpg12;
          xpg13 = xpgPkgs.xpg13;
          xpg14 = xpgPkgs.xpg14;
          xpg15 = xpgPkgs.xpg15;
          xpg16 = xpgPkgs.xpg16;
          xpg17 = xpgPkgs.xpg17;
          xpg18 = xpgPkgs.xpg18;
          xpg19 = xpgPkgs.xpg19;
          xpg20 = xpgPkgs.xpg20;
        }
      );

      apps = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          xpgPkgs = import ./nix/packages.nix { inherit pkgs; };
          mkApp = name: drv: {
            type = "app";
            program = "${drv}/bin/${name}";
          };
        in
        {
          default = mkApp "xpg" xpgPkgs.xpg;

          xpg12 = mkApp "xpg12" xpgPkgs.xpg12;
          xpg13 = mkApp "xpg13" xpgPkgs.xpg13;
          xpg14 = mkApp "xpg14" xpgPkgs.xpg14;
          xpg15 = mkApp "xpg15" xpgPkgs.xpg15;
          xpg16 = mkApp "xpg16" xpgPkgs.xpg16;
          xpg17 = mkApp "xpg17" xpgPkgs.xpg17;
          xpg18 = mkApp "xpg18" xpgPkgs.xpg18;
          xpg19 = mkApp "xpg19" xpgPkgs.xpg19;
          xpg20 = mkApp "xpg20" xpgPkgs.xpg20;

          xpg-core = mkApp "xpg-core" xpgPkgs.xpg-core;
        }
      );
    };
}
