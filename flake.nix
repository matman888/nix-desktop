{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    zen-browser= {
     url = "github:youwen5/zen-browser-flake";
       };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
     };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
    

      # Optional but recommended to limit the size of your system closure.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium = {
  url = "github:schembriaiden/helium-browser-nix-flake";
  inputs.nixpkgs.follows = "nixpkgs";
};
    
};

  outputs = { self, nixpkgs , home-manager , plasma-manager , lanzaboote, ... } @ inputs:
  
{
  nixosConfigurations.workstation = nixpkgs.lib.nixosSystem {
     specialArgs ={ inherit inputs; };
     system ="x86_64-linux";
        modules = [
	  ./configuration.nix
          ./desktop.nix
          ./hw-desktop.nix

          home-manager.nixosModules.home-manager
           {
             home-manager = {
               useGlobalPkgs = true;
               useUserPackages = true;
               users.matteo = import ./home.nix;
               backupFileExtension = "backup";
               sharedModules = [ plasma-manager.homeModules.plasma-manager ];
             };
          }
      ];
    };
nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
     specialArgs ={ inherit inputs; };
     system ="x86_64-linux";
        modules = [
	  ./configuration.nix
          ./hw-laptop.nix
          ./laptop.nix
          lanzaboote.nixosModules.lanzaboote
                    home-manager.nixosModules.home-manager
             {
             home-manager = {
               useGlobalPkgs = true;
               useUserPackages = true;
               users.matteo = import ./home.nix;
               backupFileExtension = "backup";
               sharedModules = [ plasma-manager.homeModules.plasma-manager ];
             };
          }
      ];
    };

  };
}
