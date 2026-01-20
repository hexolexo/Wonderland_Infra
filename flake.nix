{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    secrets.url = "git+ssh://git@localgit/secrets.git";
    deploy-rs.url = "github:serokell/deploy-rs";
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = {
    self,
    nixpkgs,
    deploy-rs,
    agenix,
    secrets,
    ...
  }: {
    nixosConfigurations.the_forgotten_wonderland = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit secrets self;};
      modules = [
        ./configuration.nix
        agenix.nixosModules.default
      ];
    };
    deploy.nodes.the_forgotten_wonderland = {
      hostname = "10.0.0.12";
      remoteBuild = true;
      profiles.system = {
        user = "root";
        sshUser = "root";
        path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.the_forgotten_wonderland;
      };
    };
    devShells.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.mkShell {
      packages = [deploy-rs.packages.x86_64-linux.default];
    };
  };
}
