mock_provider "aws" {}
variables {
  admin_cidr           = "203.0.113.10/32"
  admin_ssh_public_key = "ssh-ed25519 unused-offline-test-key"
}
run "retirement_has_no_billable_instance_or_ip" {
  command = plan
  variables { retire_instance = true }
  assert {
    condition     = length(aws_lightsail_instance.app) == 0 && length(aws_lightsail_static_ip.app) == 0 && length(aws_lightsail_static_ip_attachment.app) == 0 && length(aws_lightsail_instance_public_ports.app) == 0 && length(aws_route53_record.app) == 0 && length(aws_route53_record.www) == 0
    error_message = "Retirement must remove the instance, network attachment, public ports and web DNS, while external recovery snapshots remain unmanaged."
  }
}
