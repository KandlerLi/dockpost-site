# Route 53 created the zone when it registered the domain.
import {
  to = aws_route53_zone.dockpost
  id = "Z00571601B52F7I0TD9HI"
}

resource "aws_route53_zone" "dockpost" {
  name    = "dockpost.org"
  comment = "HostedZone created by Route53 Registrar"

  # The registrar delegates to this zone's name servers; a new zone would get others.
  lifecycle {
    prevent_destroy = true
  }
}

output "name_servers" {
  value = aws_route53_zone.dockpost.name_servers
}
