output "ansible_control_ip" {
  value = aws_instance.ansible_control.public_ip
}


output "target_node_ips" {
  value = aws_instance.target_node[*].public_ip
}
