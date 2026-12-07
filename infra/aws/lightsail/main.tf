resource "aws_lightsail_instance" "app" {
  count             = var.retire_instance ? 0 : 1
  name              = var.instance_name
  availability_zone = var.availability_zone
  blueprint_id      = var.blueprint_id
  bundle_id         = var.bundle_id
  ip_address_type   = "dualstack"
  user_data = templatefile("${path.module}/cloud-init.sh", {
    admin_ssh_public_key = var.admin_ssh_public_key
  })

  add_on {
    type          = "AutoSnapshot"
    snapshot_time = var.snapshot_time_utc
    status        = "Enabled"
  }

  tags = {
    Name = var.instance_name
  }
}

resource "aws_lightsail_static_ip" "app" {
  count = var.retire_instance ? 0 : 1
  name  = "${var.instance_name}-ip"
}

resource "aws_lightsail_static_ip_attachment" "app" {
  count          = var.retire_instance ? 0 : 1
  instance_name  = aws_lightsail_instance.app[0].name
  static_ip_name = aws_lightsail_static_ip.app[0].name

  lifecycle {
    replace_triggered_by = [aws_lightsail_instance.app[0].id]
  }
}

resource "aws_lightsail_instance_public_ports" "app" {
  count         = var.retire_instance ? 0 : 1
  instance_name = aws_lightsail_instance.app[0].name

  lifecycle {
    replace_triggered_by = [aws_lightsail_instance.app[0].id]
  }

  port_info {
    protocol          = "tcp"
    from_port         = 22
    to_port           = 22
    cidrs             = [var.admin_cidr]
    cidr_list_aliases = ["lightsail-connect"]
  }

  port_info {
    protocol  = "tcp"
    from_port = 80
    to_port   = 80
    cidrs     = ["0.0.0.0/0"]
  }

  port_info {
    protocol  = "tcp"
    from_port = 443
    to_port   = 443
    cidrs     = ["0.0.0.0/0"]
  }
}

data "aws_route53_zone" "primary" {
  name         = "${var.domain_name}."
  private_zone = false
}

resource "aws_route53_record" "app" {
  count   = var.retire_instance ? 0 : 1
  zone_id = data.aws_route53_zone.primary.zone_id
  name    = var.domain_name
  type    = "A"
  ttl     = 300
  records = [aws_lightsail_static_ip.app[0].ip_address]
}

resource "aws_route53_record" "www" {
  count   = var.retire_instance ? 0 : 1
  zone_id = data.aws_route53_zone.primary.zone_id
  name    = "www.${var.domain_name}"
  type    = "CNAME"
  ttl     = 300
  records = [var.domain_name]
}
