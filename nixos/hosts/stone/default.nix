{ inputs, ... }:

rec {
  system = "x86_64-linux";
  modules = [
    ./configuration.nix
    ./hardware.nix
    ./websites.nix
    ./hiddenservice.nix
    ./mailserver.nix
    ./monitoring.nix
    ./headscale.nix
    ./tunnel.nix
    inputs.sops-nix.nixosModules.sops
    inputs.simple-nixos-mailserver.nixosModules.default
  ];
  nixosInput = inputs.nixos;
  pkgs = import nixosInput {
    inherit system;
    overlays = builtins.attrValues inputs.self.overlays;
  };
  hostname = "stone.tdude.co";
  # stone.tdude.co now names the OCI cluster, so deploys go to the address
  targetHost = "158.69.200.227";
  magicRollback = false; # set to false when changing net config
  format = "iso";
}
