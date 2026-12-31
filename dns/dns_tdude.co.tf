resource "cloudflare_zone" "tdude_co" {
  name = "tdude.co"
  account = {
    id = "2b4b7b075ea5f723e423aaee08c09e4d"
  }
  # id = "c802e5f57a27af705373d5d3570649f0"
}

resource "cloudflare_zone_dnssec" "tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  status  = "active"
}

resource "cloudflare_dns_record" "cadvisor_bedrock_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "cadvisor.lava.tdude.co"
  content = "traefik.lava.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "fleetfoot-ilo_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "fleetfoot-ilo.235.tdude.co"
  content = "2a0c:9a46:636:24:29c:2ff:fea5:346c"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "stormfeather-ilo_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stormfeather-ilo.235.tdude.co"
  content = "2a0c:9a46:636:24:b6b5:2fff:feef:9766"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sassaflash-ilo_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "sassaflash-ilo.235.tdude.co"
  content = "2a0c:9a46:636:24:b6b5:2fff:fee9:cd36"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "k8s-235" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "k8s.235.tdude.co"
  content = "2a0c:9a46:636:29::8:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "registry_tdude_co-CNAME" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "registry.tdude.co"
  content = "traefik.lava.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "git_tdude_co-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "git.tdude.co"
  content = "65.109.116.164"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "git_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "git.tdude.co"
  content = "2a01:4f9:3051:104f::3"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "lolisafe_tdude_co-9452bcc45958fa18bd91f1e3c4c5db6d" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "lolisafe.tdude.co"
  content = "traefik.lava.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "soarin-ilo_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "soarin-ilo.235.tdude.co"
  content = "2a0c:9a46:636:24:29c:2ff:fe9b:abf2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "stone_tdude_co-9998baa886c316c0567b2cfbd3865b9f" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stone.tdude.co"
  content = "158.69.200.227"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "vpn_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "vpn.tdude.co"
  content = "stone.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co-1661589aaef2dd9259f07d22951c6f35" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "tdude.co"
  content = "158.69.200.227"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "www_tdude_co-87e4f41d905d3b6116f38c416dbbd036" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "www.tdude.co"
  content = "158.69.200.227"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "_235-gw_235_tdude_co-f7e5fb3735adc924b4e04b0887a65270" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "235-gw.235.tdude.co"
  content = "2a0c:9a46:633:1::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "_235_tdude_co-b73dce106a455e5ba493ea51f4ac61b6" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "235.tdude.co"
  content = "2a0c:9a46:633:1::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "_305-1700-gw_305-1700_tdude_co-55c277d95f2b6c7d6d077a3732742e5e" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "305-1700-gw.305-1700.tdude.co"
  content = "2a0c:9a46:633:2::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "_305-1700_tdude_co-1bdb980fa9e481c74caf8dd3d3030848" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "305-1700.tdude.co"
  content = "2a0c:9a46:633:2::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "auth_lava_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "auth.lava.tdude.co"
  content = "traefik.lava.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "soarin_tdude_co-68d3dc90cd44a475929631c7a74f3e3f" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "soarin.235.tdude.co"
  content = "2a0c:9a46:636:29::7"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "stormfeather_235_tdude_co_AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stormfeather.235.tdude.co"
  content = "2a0c:9a46:636:29::6"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sassaflash_235_tdude_co_AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "sassaflash.235.tdude.co"
  content = "2a0c:9a46:636:29::5"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "grafana_lava_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "grafana.lava.tdude.co"
  content = "traefik.lava.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "inspiron530_260_tdude_co-54898725081cdac5098dffb842814fed" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "inspiron530.260.tdude.co"
  content = "2607:fa48:6eca:a751:ac0:5b71:3ca0:a163"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "monitor_lava_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "monitor.lava.tdude.co"
  content = "traefik.lava.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "stone_tdude_co-8e4a8fb614f12b4a8e2bada62a41396b" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stone.tdude.co"
  content = "2607:5300:205:200::1:1407"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co-c65f52f200afd91efed739ab5122adf1" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "tdude.co"
  content = "2607:5300:205:200::1:1407"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "spitfire_235_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spitfire.235.tdude.co"
  content = "2a0c:9a46:636:29:225:90ff:fe86:9cd6"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "spitfire-bmc_235_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spitfire-bmc.235.tdude.co"
  content = "2a0c:9a46:636:24:225:90ff:fe86:fb4c"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "spitfire_storage_235_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spitfire.storage.235.tdude.co"
  content = "2a0c:9a46:636:28:e61d:2dff:fe90:80fe"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "firestreak_235_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "firestreak.235.tdude.co"
  content = "2a0c:9a46:636:29:225:90ff:fe86:9cd2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "firestreak-bmc_235_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "firestreak-bmc.235.tdude.co"
  content = "2a0c:9a46:636:24:225:90ff:fe86:fb4a"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "firestreak_storage_235_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "firestreak.storage.235.tdude.co"
  content = "2a0c:9a46:636:28:f652:14ff:fea2:89ec"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "www_tdude_co-110da07cb7c67be474675d1b2b7a6af6" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "www.tdude.co"
  content = "2607:5300:205:200::1:1407"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co-7dec68f62be8c7fd1afc990a62611dfd" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "tdude.co"
  data = {
    flags = 0
    tag   = "iodef"
    value = "mailto:tristan@tdude.co"
  }
  type    = "CAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co-62ff3f5817cd2f7a41790bb0ad4d24c1" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "tdude.co"
  data = {
    flags = 0
    tag   = "issue"
    value = "letsencrypt.org"
  }
  type    = "CAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "bunker_tdude_co-81c215b5dfa5022bba6f7d87199d1986" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "bunker.tdude.co"
  content = "guillaumemercier.com"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "fleetfoot_tdude_co-7f7bb593122417df90d1af665407b0ce" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "fleetfoot.tdude.co"
  content = "235.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "imap_tdude_co-4f31c8d9fb1291a080af75741456cae6" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "imap.tdude.co"
  content = "tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "legacy_tdude_co-39a6af77e769f2e69db5387e1398af2d" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "legacy.tdude.co"
  content = "stone.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "monitoring_tdude_co" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "monitoring.tdude.co"
  content = "stone.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "STAR_mc_auth_tdude_co-5ee27ab64a29423afad6c2f70ef9d614" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "*.mc.auth.tdude.co"
  content = "235.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "STAR_mcdev_auth_tdude_co-d8e71bc4d0eb37fe5e3a60d19df768e6" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "*.mcdev.auth.tdude.co"
  content = "305-1700.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "STAR_localhost4_tdude_co-CNAME" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "*.localhost4.tdude.co"
  content = "localhost4.tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "localhost4_tdude_co-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "localhost4.tdude.co"
  content = "127.0.0.1"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "smtp_tdude_co-8831319c8ac7c5fe14007b106ec64abf" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "smtp.tdude.co"
  content = "tdude.co"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co-7a0081a70287ca28d715fca5b75d14b8" {
  zone_id  = cloudflare_zone.tdude_co.id
  name     = "tdude.co"
  content  = "stone.tdude.co"
  type     = "MX"
  priority = "10"
  ttl      = 1
  proxied  = false
}

resource "cloudflare_dns_record" "stone_tdude_co-f7eab1022b4fa2ea46c02d454ec60fd9" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stone.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "A3F4168116366035CA6CB0427B8E39BBFC0279C362E8651CCCAFB73B1EECF4F5"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "stone_tdude_co-7355b626ba8aa8028c6871fa64f5dae9" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stone.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "C2EBF70430B5CAB202C80D390A80C2A53859898055D81094B7ED3E386884926B"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

# SSHFP, SHA-256 only. git.tdude.co is GitLab (IPv6 :22, IPv4 :5001), not lava's sshd.
resource "cloudflare_dns_record" "sshfp_git_rsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "git.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "5C0A604AF0ED68077DB860167D35AF1A6849483C3C03F75A86A0664524114184"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_git_ecdsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "git.tdude.co"
  data = {
    algorithm   = 3
    fingerprint = "024C9C02EFB814E4E7D7F7560D0C03D759AC8693235F25165017EE4AA47524A1"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_git_ed25519" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "git.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "7FA2DD01D4E85FBB0DBC55F010FE48CA38346BFFCE690DA98A25C07B4DAB5AB7"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_lava_rsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "lava.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "B861E8783493D4BEA835DECA90D4E2BFA81397BA1D5DE4648E6E781C28A0B835"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_lava_ed25519" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "lava.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "92E1DBE0578D67C9FB8B59E526D87BB7197DA95FEE72B79614D0335BEAD26395"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_sassaflash_235_rsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "sassaflash.235.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "B7F47ED7D89117FD031045D106B62C421B60158BDF3A9F6A62DD3D3D80EFD4B8"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_sassaflash_235_ed25519" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "sassaflash.235.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "F4855EA1C61F43E8DBCD3329462D16E22826004C9D890F4DDDD599A131D09B58"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_soarin_235_rsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "soarin.235.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "A07834C86B60EA862BE0C47688153CCCA68533A98687EAFDA30B2258959AA75F"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_soarin_235_ed25519" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "soarin.235.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "1385661016675F24755421360D2D440DFD84C190397E68789036F412BA48D61C"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_spike_305_1700_rsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spike.305-1700.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "AC903010962C11990DFC07E34337DA13D99F7C841053751D14DCE854210AFEB8"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_spike_305_1700_ed25519" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spike.305-1700.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "867A2C6B3F903E52D67BD71D3BC6924B635F438668F1894CE18AD73CD5F75F78"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_stormfeather_235_rsa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stormfeather.235.tdude.co"
  data = {
    algorithm   = 1
    fingerprint = "DCB6EE8E9B34B45478E94CBB1FCF18A8C4923CEB660953315ADB8E551E8F45E6"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "sshfp_stormfeather_235_ed25519" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "stormfeather.235.tdude.co"
  data = {
    algorithm   = 4
    fingerprint = "E923A179B979AD7980F4D97DF6415F3735791F8A4DED149EBEA992D79C69001E"
    type        = 2
  }
  type    = "SSHFP"
  ttl     = 1
  proxied = false
}

# Revoked 2026-12-04: legacy 2016 selector, nothing signs with it.
resource "cloudflare_dns_record" "_201608__domainkey_tdude_co-e93f862066906dc624a65310026c16cc" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "201608._domainkey.tdude.co"
  content = "v=DKIM1; k=rsa; p="
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "dkim_tdude_mail" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "mail._domainkey.tdude.co"
  content = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAtqUHIM6dE7luX9HkKb9jZb6rxX2BSRYZMFEnf3gLtKRn4t20Y08TttIOAyiymHcGTwG6osChbnvRMZKff+NjlI7MfVVH0+hRgc0mJKWXjzIRkTUXOr9aTDmujwnYCfpJ/mCcckqNjBI4HaDBSo1i6glWinmm8U8zKORmp3SCMYttc0pTxs0Z7Lm9nJBFGxcqZEzANRHYkMLbfLM9+Khol1VnzFZZfSGag+bHRvNyhIJ+AXNLvdHoObEAa2RHm+yQUHmL+uH/La60kUhVSgDenlPivbjX/XXxqMudFJ1FDHI/JHtqzhYGFYhHGjDDMvh4Jg+MI1IxBqEPYuedt/v2+QIDAQAB"
  type    = "TXT"
  ttl     = 1
  proxied = false
}

# DKIM RSA-4096 selector, generated on stone 2026-12-04 (replaces "mail", RSA-2048)
resource "cloudflare_dns_record" "dkim_tdude_co_rsa_2026_12" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "rsa-2026-12._domainkey.tdude.co"
  content = "v=DKIM1; k=rsa; p=MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEApWfPWv0Eik3sIjMMHZ0DlwHYfqzLBckJWd5m1p5QUtRqVE1NI/f6uLrGMIyozaRD0IWCENaXnZpXnfv5dbvmr1cji+NsO3xcUy0PDlqB8Ajh40FiamzHLj5NbH45Pp8jAHSCumBnj9+lSUPINKDUnz4OuedNWhQpSayYlxDDut0JboIuaLFE2MJiNMSjQigTqTXbTwkUHFnGAanpOgtX55mMD0tboavzIu/qryeZI9hTVPL5nDbdTvIAmnpk6YPHNJFwmMmH5yfD8OsApBcpwkrz0bSbAbTp3xmOxXpMluw7cfrTLDUvhup6zL0N/lO+qyisTTHtDiYq5EuRC9UoT8UTiqBNeNNAA8hV796wQIzboH5yBH7UVXK31nRF5w8Zm8WZDfL49OiPYHBWvF11RKBTp5Fj04k3lO/9QoCk6OfNod/w/PbER4DuTNvvrP6bqd78wfI6/dFIg7qCg4WFVe4duxBNmYZyp2JN3YHjaoc1k+PUNLKz/GMqeTrFLgp2GELfceXliGICGskdVpq/muPGK1TRKF5X0YaLmLaoBknT6UJSmFyssMRjoqAoDiPmQQ2vZ17oyPG9m4YM2TF6lnh+d+jZss968DIa/PpoBBgl7L55CtxnsrEGjjZV8npqmPcWUcSMlwgLkvkw5OcLOmVyb01lmdx6cpczoD2L8ZECAwEAAQ=="
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co_spf" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "tdude.co"
  content = "v=spf1 mx ip4:170.9.37.188 ip6:2603:c023:4002:e900:0:4cfa:a7b5:7514 -all"
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "_dmarc_tdude_co-4de172137b73fb7c61bcfa72f2aad7db" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "_dmarc.tdude.co"
  content = "v=DMARC1; p=none; fo=d; adkim=s; aspf=r"
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "tdude_co-1c2a6f94ff74d3f858a9a0f0b7e5f45f" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "tdude.co"
  content = "google-site-verification=-ng_xi5Q6NBrXbeKYkm2nf3qC622567dqciT7BYKS8Y"
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "bedrock_tdude_co-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "bedrock.tdude.co"
  content = "135.181.141.143"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "bedrock_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "bedrock.tdude.co"
  content = "2a01:4f9:3a:15b0::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "traefik_bedrock_tdude_co-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "traefik.bedrock.tdude.co"
  content = "135.181.141.143"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "traefik_bedrock_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "traefik.bedrock.tdude.co"
  content = "2a01:4f9:3a:15b0:8::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "spike_305-1700_A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spike.305-1700.tdude.co"
  content = "172.17.51.16"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "spike_305-1700_AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "spike.305-1700.tdude.co"
  content = "2a0c:9a46:637:51::16"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "soyberry" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "soyberry.305-1700.tdude.co"
  content = "2a0c:9a46:637:51:dea6:32ff:fe99:a276"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "borgbackup_235" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "borgbackup.235.tdude.co"
  content = "2a0c:9a46:636:29:25:90ff:fe69:277d"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "vault-235" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "vault.235.tdude.co"
  content = "2a0c:9a46:636:29::9:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "lava_tdude_co-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "lava.tdude.co"
  content = "65.109.116.164"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "lava_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "lava.tdude.co"
  content = "2a01:4f9:3051:104f::1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "traefik_lava_tdude_co-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "traefik.lava.tdude.co"
  content = "65.109.116.164"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "traefik_lava_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "traefik.lava.tdude.co"
  content = "2a01:4f9:3051:104f:8::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "nixcache_tdude_co-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "nixcache.tdude.co"
  content = "2a01:4f9:3051:104f::2"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "vault-305-1700" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "vault.305-1700.tdude.co"
  content = "2a0c:9a46:637:51::9:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "k8s-305-1700" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "k8s.305-1700.tdude.co"
  content = "2a0c:9a46:637:51::8:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "ups_235" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "ups.235.tdude.co"
  content = "2a0c:9a46:636:24:2c0:b7ff:fe59:bb6d"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

# Pocket ID OIDC provider VIP
resource "cloudflare_dns_record" "id_235-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "id.235.tdude.co"
  content = "172.16.29.11"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "id_235-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "id.235.tdude.co"
  content = "2a0c:9a46:636:29::11:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

# PostgreSQL HA cluster VIP (Patroni)
resource "cloudflare_dns_record" "pg_235-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "pg.235.tdude.co"
  content = "172.16.29.10"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "pg_235-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "pg.235.tdude.co"
  content = "2a0c:9a46:636:29::10:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

# Pocket ID OIDC provider VIP (305-1700)
resource "cloudflare_dns_record" "id_305-1700-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "id.305-1700.tdude.co"
  content = "172.17.51.11"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "id_305-1700-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "id.305-1700.tdude.co"
  content = "2a0c:9a46:637:51::11:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

# PostgreSQL cluster VIP (Patroni, 305-1700)
resource "cloudflare_dns_record" "pg_305-1700-A" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "pg.305-1700.tdude.co"
  content = "172.17.51.10"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "pg_305-1700-AAAA" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "pg.305-1700.tdude.co"
  content = "2a0c:9a46:637:51::10:1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

# Mail on OCI (cloud/k8s-oci). oci.tdude.co is a test mail domain; tdude.co
# itself is still served by stone.
resource "cloudflare_dns_record" "k8s_oci_outbound_tdude_co_a" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "k8s-oci-outbound.tdude.co"
  content = "170.9.37.188"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "k8s_oci_outbound_tdude_co_aaaa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "k8s-oci-outbound.tdude.co"
  content = "2603:c023:4002:e900:0:4cfa:a7b5:7514"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "mx_tdude_co_a" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "mx.tdude.co"
  content = "147.15.151.36"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "oci_tdude_co_mx" {
  zone_id  = cloudflare_zone.tdude_co.id
  name     = "oci.tdude.co"
  content  = "mx.tdude.co"
  type     = "MX"
  priority = 10
  ttl      = 1
}

resource "cloudflare_dns_record" "oci_tdude_co_spf" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "oci.tdude.co"
  content = "v=spf1 ip4:170.9.37.188 ip6:2603:c023:4002:e900:0:4cfa:a7b5:7514 -all"
  type    = "TXT"
  ttl     = 1
}

resource "cloudflare_dns_record" "mx_tdude_co_aaaa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "mx.tdude.co"
  content = "2603:c023:4002:e901:0:cf7d:66e3:1e70"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "oci_dkim_v1_ed25519_20261228" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "v1-ed25519-20261228._domainkey.oci.tdude.co"
  content = "\"v=DKIM1; k=ed25519; h=sha256; p=jOMb+hStHCfGQYFManwb8jUqVPnGEozj3fMsAk7E1ag=\""
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "oci_dkim_v1_rsa_20261228" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "v1-rsa-20261228._domainkey.oci.tdude.co"
  content = "\"v=DKIM1; k=rsa; h=sha256; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyPGSBZKvSaCjyj7Hv3HJ0BS2d68JHZCy/MbqIT0RIwbe2jEcpDN0yN0ifqGiLgm4xJCztvxR3DeqfSyi4nBCOHuWpM1FiW36IORKFL327x66tf29wxBdH1cQHL90oxtZ4HH3mNcaQF3+gU+gOJ1+KEDCtYxu8wo1cdA8ev2PmGwSpKjmljE5rCE\" \"Q2d7Sp/PBUJTcNhsm6gULInKYzXHQQpYcY6AIDb0mxxQK/mvopfyZMZOJwcmwlKn0PDncRWZsW/xJCqYHvTADJhGWxB2V5OFQ/mrcsql50VYJm2s81Ft3qmH1AabXCIDK8CgffQWf2/TLnaVZcvFPr10GAm8ZJQIDAQAB\""
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "oci_tdude_co_dmarc" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "_dmarc.oci.tdude.co"
  content = "\"v=DMARC1; p=reject\""
  type    = "TXT"
  ttl     = 1
  proxied = false
}

# Argo CD on OCI
resource "cloudflare_dns_record" "gitops_oci_tdude_co_a" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "gitops.oci.tdude.co"
  content = "147.15.151.36"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "gitops_oci_tdude_co_aaaa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "gitops.oci.tdude.co"
  content = "2603:c023:4002:e901:0:cf7d:66e3:1e70"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "monitoring_oci_tdude_co_a" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "monitoring.oci.tdude.co"
  content = "147.15.151.36"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "monitoring_oci_tdude_co_aaaa" {
  zone_id = cloudflare_zone.tdude_co.id
  name    = "monitoring.oci.tdude.co"
  content = "2603:c023:4002:e901:0:cf7d:66e3:1e70"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}
