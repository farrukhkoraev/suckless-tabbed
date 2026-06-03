{
  description = "suckless tabbed - generic tabbed interface";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    packages.aarch64-linux.tabbed = nixpkgs.legacyPackages.aarch64-linux.stdenv.mkDerivation {
      pname = "tabbed";
      version = "0.7";

      src = ./.;

      nativeBuildInputs = [
        nixpkgs.legacyPackages.aarch64-linux.pkg-config
      ];

      buildInputs = with nixpkgs.legacyPackages.aarch64-linux; [
        libX11
        libXft
        freetype
      ];

      makeFlags = [ "PREFIX=$(out)" ];

      meta = with nixpkgs.legacyPackages.aarch64-linux.lib; {
        description = "Simple generic tabbed frontend to xembed-aware applications";
        homepage = "https://tools.suckless.org/tabbed/";
        license = licenses.mit;
        platforms = [ "aarch64-linux" ];
      };
    };

    packages.aarch64-linux.default = self.packages.aarch64-linux.tabbed;

    devShells.aarch64-linux.default =
      nixpkgs.legacyPackages.aarch64-linux.mkShell {
        inputsFrom = [ self.packages.aarch64-linux.tabbed ];
      };
  };
}
