{ ... }:
{
  sops.secrets.attic-ci-token.mode = "0400";

  services.nginx = {
    enable = true;
    clientMaxBodySize = "0";
    virtualHosts."nixcache.tdude.co" = {
      listenAddresses = [ "[2a01:4f9:3051:104f::2]" ];
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        proxyPass = "http://[::1]:58345";
        proxyWebsockets = true;
      };
    };
  };

  services.atticd = {
    enable = true;

    # Replace with absolute path to your credentials file
    environmentFile = "/var/lib/secrets/atticd";

    settings = {
      listen = "[::1]:58345";
      api-endpoint = "https://nixcache.tdude.co/";
      substituter-endpoint = "https://nixcache.tdude.co/";
      
      storage = {
        type = "s3";
        bucket = "tdude-nix-cache";
        region = "us-west-000";
        endpoint = "https://s3.us-west-000.backblazeb2.com";
      };

      # Expire paths not accessed within the retention period. Applies to
      # every cache that has no retention period of its own.
      garbage-collection = {
        interval = "12 hours";
        default-retention-period = "90 days";
      };

      # Data chunking
      #
      # Chunking is disabled: storage lives in B2 us-west while atticd runs
      # in Helsinki, so serving a chunked NAR costs one transatlantic B2
      # round trip per chunk (~15 min for a 480 MiB kubernetes NAR at 64 KiB
      # chunks). Whole-NAR objects stream at link bandwidth instead, at the
      # cost of cross-version deduplication. NARs uploaded before this change
      # remain chunked until they expire.
      #
      # atticd still requires the size fields below even when disabled.
      chunking = {
        # The minimum NAR size to trigger chunking
        #
        # If 0, chunking is disabled entirely for newly-uploaded NARs.
        # If 1, all NARs are chunked.
        nar-size-threshold = 0;

        # The preferred minimum size of a chunk, in bytes
        min-size = 16 * 1024; # 16 KiB

        # The preferred average size of a chunk, in bytes
        avg-size = 64 * 1024; # 64 KiB

        # The preferred maximum size of a chunk, in bytes
        max-size = 256 * 1024; # 256 KiB
      };
    };
  };
}
