#AWS EC2 instance Terraform Outputs
#Public EC2 Instances - Bastion Host

## ec2_bastion_public_instance_ids
output "ec2_bastion_public_instance_ids" {
  description = "ec2 bastion instance ids"
  value = module.ec2_public.id
}

##ec2_bastion_public_ip
output "ec2_bastion_public_ip" {
  description = "public ec2 bastion instance ip"
  value = module.ec2_public.public_ip
}