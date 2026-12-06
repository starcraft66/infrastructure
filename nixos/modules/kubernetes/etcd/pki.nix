{ config, lib, pkgs, ... }:

with pkgs.lib.tdude.vault;
let
  pki = config.services.tdude.kubernetes.etcd.pki;
  cfg = config.services.tdude.kubernetes.etcd;
  fqdn = "${config.networking.hostName}.${config.networking.domain}";
  # etcd verifies a connecting member's certificate against its source address:
  # IP SANs first, then a reverse+forward DNS lookup of the DNS SANs. These nodes
  # have no PTR records (LLMNR answers with short names, slowly) and /etc/hosts
  # maps the node's own FQDN to 127.0.0.2, so the DNS path rejects or stalls new
  # peer connections (e.g. the leader's /version probes that gate cluster-version
  # upgrades). Listing the node's own addresses lets VerifyHostname match directly.
  # dummy0 carries the node-local CoreDNS address shared by every node; leave it out.
  ipSans = lib.unique (lib.concatMap
    (i: map (a: a.address) (i.ipv4.addresses ++ i.ipv6.addresses))
    (lib.attrValues (removeAttrs config.networking.interfaces [ "dummy0" ])));
in {
  systemd.tmpfiles.rules = lib.mkIf cfg.enable [
    "d /var/lib/secrets/etcd 0700 etcd etcd -"
  ];

  security.sudo.extraRules = lib.mkIf cfg.enable 
    [ (mkRestartServiceSudoersRule "etcd" [ "etcd" ]) ];

  services.vault-agent.instances.etcd = lib.mkIf cfg.enable 
    (mkVaultAgentInstance "etcd" null pki.vaultURL pki.vaultSNI [
      (mkVaultAgentTemplate "/var/lib/secrets/etcd/server-complete.pem" [ "etcd" ] (mkEtcdServerCertificateTemplate pki.clusterName fqdn ipSans))
      (mkVaultAgentTemplate "/var/lib/secrets/etcd/peer-complete.pem" [ "etcd" ] (mkEtcdPeerCertificateTemplate pki.clusterName fqdn ipSans))
    ]);

  # give vault-agent some time to render secrets before dependent services
  # start up and blow up because their TLS certificates don't exist yet,
  # causing the activation script to fail
  systemd.services."vault-agent-etcd".serviceConfig.ExecStartPost = lib.mkIf cfg.enable "${pkgs.coreutils}/bin/sleep 5";
}