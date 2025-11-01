output "bastion_public_ip" {
  value = aws_instance.bastion.public_ip
}

output "bastion_public_dns" {
  value = aws_instance.bastion.public_dns
}

output "nginx_private_ip" {
  value = aws_instance.nginx.private_ip
}

output "bastion_private_key_pem" {
  value     = tls_private_key.bastion_key.private_key_pem
  sensitive = true
}