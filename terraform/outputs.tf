# This file defines the final output values for the entire project.
# These outputs are crucial for Ansible and for post-provisioning validation.

# Output a list of public IPs for all Linux VMs. This is a common requirement for Ansible inventories.
output "linux_vm_public_ips" {
  description = "A map of the public IP addresses of the Linux VMs."
  value = {
    for instance, vm in module.linux_vms : instance => vm.public_ip_address
  }
}

# Output a list of public FQDNs for all Linux VMs.
output "linux_vm_public_fqdns" {
  description = "A map of the FQDNs of the Linux VMs."
  value = {
    for instance, vm in module.linux_vms : instance => vm.public_ip_fqdn
  }
}

# Output a list of private IPs for all Linux VMs.
output "linux_vm_private_ips" {
  description = "A map of the private IP addresses of the Linux VMs."
  value = {
    for instance, vm in module.linux_vms : instance => vm.private_ip_address
  }
}

# Output the public IP address of the Load Balancer.
output "load_balancer_public_ip" {
  description = "The public IP address of the load balancer."
  value       = azurerm_public_ip.lb_public_ip.ip_address
}

# Output the Fully Qualified Domain Name (FQDN) of the Load Balancer.
# This is used to test the load-balanced website functionality.
output "load_balancer_fqdn" {
  description = "The FQDN of the load balancer."
  value       = azurerm_public_ip.lb_public_ip.fqdn
}

