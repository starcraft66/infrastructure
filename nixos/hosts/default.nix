{ inputs, ... }:

let
  systems = {
    sassaflash = import ./sassaflash { inherit inputs lib; };
    stormfeather = import ./stormfeather { inherit inputs lib; };
    soarin = import ./soarin { inherit inputs lib; };
    stone = import ./stone { inherit inputs; };
    lava = import ./lava { inherit inputs; };
    spike = import ./spike { inherit inputs lib; };
  };

  inherit (inputs.nixpkgs) lib;

  merge = list:
    lib.zipAttrsWith
      (
        _: values:
        let
          nestedNames = builtins.concatLists (map builtins.attrNames values);
        in
        assert
          builtins.length (lib.unique nestedNames)
          == builtins.length nestedNames;
        lib.foldl' lib.recursiveUpdate { } values
      )
      list;

  generateNixosSystems = builtins.mapAttrs (name: system:
    system.nixosInput.lib.nixosSystem {
      inherit (system) system pkgs;
      modules = system.modules ++ [ ./${name}/bootloader.nix ] ++ (import ../modules);
      specialArgs = { inherit inputs; };
    });

  generateImageConfigurations = builtins.mapAttrs (name: system:
    system.nixosInput.lib.nixosSystem {
      inherit (system) system pkgs;
      # Installer images cannot include the installed system's bootloader configuration.
      modules = lib.remove ./${name}/bootloader.nix (system.modules ++ (import ../modules));
      specialArgs = { inherit inputs; };
    });

  generateVmImages = systems: imageConfigurations:
    lib.mapAttrsToList (name: system: {
      ${system.system}.${name} = imageConfigurations.${name}.config.system.build.images.${system.format};
    }) systems;

  generateDeployRsProfiles = systems:
    lib.mapAttrsToList (name: system: {
      nodes.${name} = {
        inherit (system) hostname magicRollback;
        profiles.system = {
          sshUser = "root";
          user = "root";
          path = inputs.deploy-rs.lib.${system.system}.activate.nixos
            inputs.self.nixosConfigurations.${name};
        };
      };
    }) systems;

  generateColmenaNodes = systems:
    lib.mapAttrs
      (name: system: { name, nodes, ... }:
        {
          imports = system.modules ++ (import ../modules) ++
          [ ./${name}/bootloader.nix
            ./${name}/keys.nix
            # Replicate the setup in
            # https://github.com/NixOS/nixpkgs/blob/23cbb250f3bf4f516a2d0bf03c51a30900848075/flake.nix#L33-L41
            # because colmena instantiates nixpkgs differently
            # We also can't just pass the nixpkgs input to colmena instead of an already-instantiated version
            # because it leads to:
            # error: Passing a path to Nixpkgs as meta.nodeNixpkgs.spike is no longer accepted with Flakes.
            ({ config, pkgs, lib, ... }: {
              config.nixpkgs.flake.source = system.nixosInput.outPath;
              # Colmena imports eval-config.nix directly without nixpkgs' flake `lib`,
              # so supply the flake revision/version metadata manually to match
              # `nixosConfigurations` (and thus the closures CI pushes to the cache).
              config.system.nixos.versionSuffix = system.nixosInput.lib.trivial.versionSuffix;
              config.system.nixos.revision = system.nixosInput.lib.trivial.revisionWithDefault null;
            })
          ];
          deployment = {
            targetUser = "root";
            targetHost = system.targetHost or system.hostname;
            targetPort = 22;
            replaceUnknownProfiles = true;
            tags = system.tags or [];
          };
        })
      systems;

  generateColmenaNixpkgs = systems:
    lib.mapAttrs (name: system: system.pkgs) systems;

  mergeVmImages = systems: imageConfigurations: merge (generateVmImages systems imageConfigurations);

  mergeDeployRsProfiles = systems: merge (generateDeployRsProfiles systems);
in let
  nixosConfigurations = generateNixosSystems systems;
  imageConfigurations = generateImageConfigurations systems;
in {
  inherit nixosConfigurations;
  packages = mergeVmImages systems imageConfigurations;
  deploy = mergeDeployRsProfiles systems;
  colmenaHive = inputs.colmena.lib.makeHive ((generateColmenaNodes systems) // {
    meta = {
      # dummy nixpkgs that won't be used
      nixpkgs = import inputs.nixpkgs { system = "x86_64-linux"; };
      specialArgs = {
        inherit inputs;
      };
      nodeNixpkgs = generateColmenaNixpkgs systems;
    };
  });
  checks =
    builtins.mapAttrs (system: deployLib: deployLib.deployChecks inputs.self.deploy)
    inputs.deploy-rs.lib;
}
