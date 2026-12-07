output "instance_name" {
  value = try(aws_lightsail_instance.app[0].name, null)
}

output "public_ip" {
  value = try(aws_lightsail_static_ip.app[0].ip_address, null)
}

output "temporary_hostname" {
  value = var.retire_instance ? null : "alpha-poker.${aws_lightsail_static_ip.app[0].ip_address}.sslip.io"
}

output "primary_hostname" {
  value = var.domain_name
}

output "www_hostname" {
  value = "www.${var.domain_name}"
}

output "site_url" {
  value = var.retire_instance ? null : "https://${var.domain_name}"
}

output "ssh_user" {
  value = try(aws_lightsail_instance.app[0].username, null)
}
