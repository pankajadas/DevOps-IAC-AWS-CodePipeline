module "public_bastion_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "~>5.3.0"

  name = "${local.name}-public-bastion-sg"
  description = "Security group with SSH open for everyone(IPv4 CIDR), egress ports are all open to world"
  vpc_id = module.vpc.vpc_id

  #Ingress Rules & CIDR Block
  ingress_rules = ["ssh-tcp"]
  ingress_cidr_blocks = ["0.0.0.0/0"]
  #Egress rules-all open
  egress_rules = ["all-all"]
  tags = local.common_tags
}