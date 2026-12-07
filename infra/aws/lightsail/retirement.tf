variable "retire_instance" {
  description = "Reviewed shutdown after retained recovery verification: remove instance, public ports, static IP and web DNS while retaining the Route 53 zone and manual snapshots."
  type        = bool
  default     = false
}

moved {
  from = aws_lightsail_instance.app
  to   = aws_lightsail_instance.app[0]
}

moved {
  from = aws_lightsail_static_ip.app
  to   = aws_lightsail_static_ip.app[0]
}

moved {
  from = aws_lightsail_static_ip_attachment.app
  to   = aws_lightsail_static_ip_attachment.app[0]
}

moved {
  from = aws_lightsail_instance_public_ports.app
  to   = aws_lightsail_instance_public_ports.app[0]
}

moved {
  from = aws_route53_record.app
  to   = aws_route53_record.app[0]
}

moved {
  from = aws_route53_record.www
  to   = aws_route53_record.www[0]
}
