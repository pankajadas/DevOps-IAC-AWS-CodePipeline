#ACM modules - To create and verify SSL certificate
module "acm" {
  source  = "terraform-aws-modules/acm/aws"
  version = "6.1.0"


domain_name = trimsuffix(data.aws_route53_zone.mydomain.name, ".")
zone_id     = data.aws_route53_zone.mydomain.zone_id

subject_alternative_names = [
  #"*.pankajadastech.in"
  var.dns_name
]

tags = local.common_tags
validation_method = "DNS"
wait_for_validation = true
}

output "this_acm_certificate_arn" {
  description = "The ARN of the certificate"
  value       = module.acm.acm_certificate_arn
}