{ config
, inputs
, lib
, pkgs
, ...
}:

let
  cfg = config.services.tdude.k8s-305-1700-1;
  profile = inputs.self.lib.kubernetesClusters."k8s-305-1700-1";
  mkKubernetesClusterConfig = import ../../lib/mk-kubernetes-cluster-config.nix { inherit lib; };
in
{
  options.services.tdude.k8s-305-1700-1 = {
    enable = lib.mkEnableOption "Enable the k8s-305-1700-1 node role";
    primaryNetworkInterface = lib.mkOption {
      type = pkgs.lib.tdude.net.types.interfaceName;
      description = "The primary network interface for the node";
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      (mkKubernetesClusterConfig {
        inherit config cfg profile;
      })
      {
        services.tdude.kubernetes.worker.nvidia.enable = true;
      }
    ]
  );
}
