{
  description = "riak_core_lite: build and development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      beamPkgsFor = pkgs: pkgs.beam.packages.erlang_29;
    in
    {
      devShells = forAllSystems (
        pkgs:
        let
          beamPkgs = beamPkgsFor pkgs;
        in
        {
          default = pkgs.mkShell {
            packages = [
              beamPkgs.erlang
              beamPkgs.rebar3
              pkgs.gnumake
            ];
          };
        }
      );

      formatter = forAllSystems (pkgs: pkgs.nixfmt);
    };
}
