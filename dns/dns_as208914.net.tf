resource "cloudflare_zone" "as208914_net" {
  name = "as208914.net"
  account = {
    id = "2b4b7b075ea5f723e423aaee08c09e4d"
  }
}

# Busted since V5
# resource "cloudflare_zone_dnssec" "as208914_net_dnssec" {
#   zone_id = cloudflare_zone.as208914_net.id
# }

resource "cloudflare_dns_record" "lg_as208914_net-AAAA" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "lg.as208914.net"
  content = "2a0c:9a46:632::1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "yyz-r1_as208914_net-AAAA" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "yyz-r1.as208914.net"
  content = "2a0c:9a46:633::1"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "yyz-r1_backdoor_as208914_net-AAAA" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "yyz-r1.backdoor.as208914.net"
  content = "2001:19f0:b001:9ad:5400:4ff:fe8e:d98e"
  type    = "AAAA"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "yyz-r1_backdoor_as208914_net-A" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "yyz-r1.backdoor.as208914.net"
  content = "137.220.55.38"
  type    = "A"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "mail" {
  zone_id  = cloudflare_zone.as208914_net.id
  name     = "as208914.net"
  content  = "stone.tdude.co"
  type     = "MX"
  priority = "10"
  ttl      = 1
  proxied  = false
}

resource "cloudflare_dns_record" "geo_as208914_net-CNAME" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "geo.as208914.net"
  content = "starcraft66.github.io"
  type    = "CNAME"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "dkim_as208914_net" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "201608._domainkey.as208914.net"
  content = "v=DKIM1; k=rsa; s=email; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyxeUzz+l0IQZG0Nn7CJgroSmazG4p0azC1nyydwkZ9nKQ0H5en9dNClX8Epw6onyn8sqYpQQoBhW/TgMBjvmFZp9zOZxddCxgR3vAckeTUtiLR7F4hI339xyXhQgnVsQNCglTGaz27ca/WXVByp13A5cqXnu1V7r+9xVlteXrs2OdCehtDRnRfWBZR13yifeKTLUWJ444T5K4wjqRf5oApJKTcLi6S+fVK3eDJ2hm0Yvre1vMrJhz+zoLvUNyujxZAlkx+Me/bFxqTu3dFSUo8ySaWaNhBPu1CePQ4Jc+1AoRAUOz2sx5SyT12s/0dBa3gJnP2SKCzHZTjERNfiPHwIDAQAB"
  type    = "TXT"
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "dkim_as208914_mail" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "mail._domainkey.as208914.net"
  content = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAzxbexjYz/71o/Ci7XIofTWZNEphc/0a4RVzVV3wX7tocZISGew2w+6+bPWScJJ7SsHSHyd8q99EgWl6XZJQu8otMOJJa5EPOZ/UolEB7z9zS1nK2eq/BQMLJfrT0yeti73fe2qsphpEfKoMxMTBF73y/Gn+A6uC12/CCgPncioR6kwAdbl5S/vZ+0Vt0Kyx0PpXgF/mjaEuUGHbTtA7cqdOdDFVjXVI6/+J7qVhV8AYyAebbS/l0/SHoFHQpxQRNr4iZ71KwNEXCewANNqoiGBXLzIH9+N/obZ+qWaF1siUVUfPZwG2ahGgM3QZENySX+N6/7jRdl+MZT5CROLjVgQIDAQAB"
  type    = "TXT"
  ttl     = 1
  proxied = false
}

# DKIM RSA-4096 selector, generated on stone 2026-12-04 (replaces "mail", RSA-2048)
resource "cloudflare_dns_record" "dkim_as208914_net_rsa_2026_12" {
  zone_id = cloudflare_zone.as208914_net.id
  name    = "rsa-2026-12._domainkey.as208914.net"
  content = "v=DKIM1; k=rsa; p=MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAq4ZCVY38VhHltkvCRMP1Pao9Ac4hTt3SqE68c+zxj+wwo6OHKjK4drtKvVOIDmkMg1W8/WE7oh7Rfkxa1s4n7X/riwJZoYop4rNda9iwLJxV8eU315yOgfMglW2SG9lkKtoVZf7+rBcKSafibq+MolDoBhrFbBv7V+KsoMrVTqHQ1IvIzxtXh4D5hVlmeNXBQov1UzQ5rgCrHzV8HHe1EixZJZ5mmtlrm2n4LZcfMArUXTriLyCe48s5P2GLCxIZuxrWq13oyaH3i9dgJ7D9cVSSXzt1Vz1x7k9XWojArL6/mlS37d1BZU3onZ/Q4zap+niHuifFFthXydxwNkM8Tu/oZTxjEUU0MhAew3Wcpb5EDcz37iPEbXRLJXRtSevv+kSeOEf8lyFlEPk7pEteliR1UFPck67d4EydL+X0JOU0Lm1FuOfF3fMzm4SESXrPMPtql6q3AvhEB3wdnhVNSMkgfjK/OEwAMz/PV7gzdSFiwrwvydElKQm3Jnw0vajaq/5wBrIKB+jnCpBDF6/O35Je/mOLtx7C9WBntlpzPSWuKLSzkdj8g7Exb5WRt1x1KI4ieihxGxVVI+7Q0tQK+3xs1HaEYTEQKheioKBDpthitPVfc2Or9wDZYJSJqvMWEOoECHUQrFO0+DcCbed0pkct78+NWXbwE283aIN3hEkCAwEAAQ=="
  type    = "TXT"
  ttl     = 1
  proxied = false
}
