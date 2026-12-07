{ pkgs, config, lib, ... }:

# Pod networking for a worker node.
#
# Nix owns the CNI *configuration* (rendered from `services.tdude.kubernetes.worker.cni`),
# while the CNI operators running in the cluster (Cilium, Multus, ...) install and
# upgrade their own *binaries* into /opt/cni/bin through their DaemonSets, pinned by
# their chart/manifest versions. The charts must therefore be told not to write any
# CNI config (Cilium: `cni.customConf: true`).

let
  cfg = config.services.tdude.kubernetes.worker;
  kubeletCfg = config.services.kubernetes.kubelet;

  # CNI plugin config entries, by name. Their binaries come from the in-cluster operators.
  primaryPlugins = {
    cilium = {
      name = "cilium";
      type = "cilium-cni";
    };
  };
  # Plugins appended after the primary in the cluster network's plugin chain (e.g. istio-cni).
  chainedPlugins = { };

  cniVersion = "0.3.1";
  primaryPlugin = primaryPlugins.${cfg.cni.primary};
  clusterNetworkPlugins = [ primaryPlugin ] ++ map (name: chainedPlugins.${name}) cfg.cni.chained;

  multusConfig = {
    name = "multus-cni-network";
    type = "multus";
    capabilities.portMappings = true;
    delegates = [
      {
        inherit cniVersion;
        name = "default-cni-network";
        plugins = clusterNetworkPlugins;
      }
    ];
    kubeconfig = "/etc/cni/multus.d/multus.kubeconfig";
  };
in
{
  options.services.tdude.kubernetes.worker.cni = {
    primary = lib.mkOption {
      type = lib.types.enum (lib.attrNames primaryPlugins);
      default = "cilium";
      description = "The CNI plugin that owns pod networking.";
    };
    chained = lib.mkOption {
      type = lib.types.listOf (lib.types.enum (lib.attrNames chainedPlugins));
      default = [ ];
      description = "CNI plugins appended after the primary plugin, in order.";
    };
    multus.enable = lib.mkEnableOption "Multus, wrapping the primary (and chained) plugins as the cluster network";
  };

  config = lib.mkIf cfg.enable (lib.mkMerge [
    {
      assertions = [
        {
          # The NixOS kubelet module only renders single-plugin `.conf` files; a plain
          # plugin chain needs a `.conflist`, which only exists inside the Multus delegate.
          assertion = cfg.cni.chained == [ ] || cfg.cni.multus.enable;
          message = "services.tdude.kubernetes.worker.cni.chained currently requires multus.enable (no .conflist rendering yet).";
        }
      ];

      services.kubernetes.kubelet.cni.config =
        if cfg.cni.multus.enable then
          [ multusConfig ]
        else
          [ (primaryPlugin // { inherit cniVersion; }) ];

      # The upstream kubelet unit empties /opt/cni/bin on every start and relinks only Nix
      # packages, which would delete the binaries installed by the CNI operators (kubelet
      # restarts don't restart their pods, so nothing would reinstall them). Keep the image
      # seeding, drop dangling links (garbage-collected store paths), and relink the Nix CNI
      # packages (the base containernetworking plugins) without touching anything else.
      # Live links to older store paths are left alone until the operators' installers
      # replace them, so this can be deployed before or after the charts.
      systemd.services.kubelet.preStart = lib.mkForce ''
        ${lib.concatMapStrings (img: ''
          echo "Seeding container image: ${img}"
          ${
            if (lib.hasSuffix "gz" img) then
              ''${pkgs.gzip}/bin/zcat "${img}" | ${pkgs.containerd}/bin/ctr -n k8s.io image import -''
            else
              ''${pkgs.coreutils}/bin/cat "${img}" | ${pkgs.containerd}/bin/ctr -n k8s.io image import -''
          }
        '') kubeletCfg.seedDockerImages}

        mkdir -p /opt/cni/bin
        ${pkgs.findutils}/bin/find /opt/cni/bin -maxdepth 1 -xtype l -delete
        ${lib.concatMapStrings (package: ''
          echo "Linking cni package: ${package}"
          ln -fs ${package}/bin/* /opt/cni/bin
        '') kubeletCfg.cni.packages}
      '';
    }

    (lib.mkIf cfg.cni.multus.enable {
      # Multus writes its kubeconfig here.
      systemd.tmpfiles.rules = [
        "d /etc/cni/multus.d 0770 root root -"
      ];
    })

    (lib.mkIf (cfg.cni.primary == "cilium") {
      environment.systemPackages = with pkgs; [ cilium-cli ];
      networking.firewall = {
        allowPing = true;
        logReversePathDrops = true;
        checkReversePath = false;
        allowedTCPPorts = [
          4240 # cilium healthcheck
          4244 # hubble api
        ];
        allowedUDPPorts = [
          8472 # cilium vxlan
        ];
      };
      boot.kernelModules = [ "ip6_tables" "ip6table_mangle" "ip6table_raw" "ip6table_filter" ];
    })
  ]);
}
