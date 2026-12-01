{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      default = inputs.self.packages.${system}.adventOfCode2026;

      adventOfCode2026 = pkgs.haskellPackages.developPackage {
        root = ./.;
      };
    }) inputs.nixpkgs.legacyPackages;

    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.mkShell {
        inputsFrom = [inputs.self.packages.${system}.default.env];
        buildInputs = [
          pkgs.haskellPackages.cabal-install
          pkgs.haskellPackages.ghc
        ];
      };
    }) inputs.nixpkgs.legacyPackages;
  };
}
