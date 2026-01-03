{
  description = "Spoofyst C++ project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-24.11-darwin";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "spoofyst";
        version = "1.0";

        src = ./.;

        nativeBuildInputs = [
          pkgs.gnumake
          pkgs.gcc
        ];

        buildPhase = ''
          make
        '';

        installPhase = ''
          mkdir -p $out/bin
          cp Bin/Spoofyst $out/bin/
        '';
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.gcc
          pkgs.gnumake
          pkgs.gdb
          pkgs.inetutils
          pkgs.nmap
          pkgs.dsniff
        ];
      };
    };
}
