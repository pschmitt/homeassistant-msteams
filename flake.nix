{
  description = "Home Assistant custom component: Microsoft Teams";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    browser-daemon = {
      url = "github:pschmitt/browser-daemon";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      browser-daemon,
    }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.msteams
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          msteams = final.callPackage ./nix/package.nix {
            browser-daemon-client =
              final.home-assistant.python3Packages.callPackage "${browser-daemon}/nix/python-client.nix"
                { };
          };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          msteams = pkgs.callPackage ./nix/package.nix {
            browser-daemon-client =
              pkgs.home-assistant.python3Packages.callPackage "${browser-daemon}/nix/python-client.nix"
                { };
          };
          default = self.packages.${system}.msteams;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
