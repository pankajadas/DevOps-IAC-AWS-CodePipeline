#Create Elastic IP for Bastion Host
#Resource - depend_on meta argument
resource "aws_eip" "bastion_eip" {
  depends_on = [module.ec2_public, module.vpc]
  instance = module.ec2_public.id
  #vpc      = true
  tags = local.common_tags
  domain = "vpc"
}

## Local exec provisioner: local-exec provisioner (Destroy-Time Provisioner - Triggered during deletion of Resource)
#provisioner "local-exec" {
#  command = "echo Destroy time provisioner `date` >> destroy-time-prov.txt"
#  working_dir = "local-exec-output-files/"
#  when = destroy
#  #on_failure = continue
#}