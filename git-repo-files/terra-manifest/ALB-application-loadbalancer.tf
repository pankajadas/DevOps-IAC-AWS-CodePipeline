# Terraform AWS Application Load Balancer
#AWS Application Load Balancer (ALB)
module "alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "9.17.0"

name = "${local.name}-alb"
load_balancer_type = "application"
vpc_id = module.vpc.vpc_id
subnets = module.vpc.public_subnets
security_groups = [module.loadbalancer-sg.security_group_id]

enable_deletion_protection = false 

#Listeners
listeners = {
  # Listener-1: my-http-https-redirect
  my-http-https-redirect = {
    port = 80
    protocol = "HTTP"
    #action_type = "redirect"
    redirect = {
      port = "443"
      protocol = "HTTPS"
      status_code = "HTTP_301"
    }
  } # End of Listener-1: my-http-https-redirect
  
  # Listener-2: my-http-listener
  my-http-listener = {
    port = 443
    protocol = "HTTPS"
    ssl_policy = "ELBSecurityPolicy-TLS13-1-2-Res-2025-07"
    certificate_arn = module.acm.acm_certificate_arn
    # Fixed response for root context
    #action_type = "fixed-response"
    fixed_response = {
      content_type = "text/plain"
      message_body = "Fixed Static message - for Root Context"
      status_code = "200"
    } # End of Fixed Response
  }

  #Loadbalancer Rules
  rules = {
    # Rule-1: myapp1-rule
    myapp1-rule = {
      actions = [{
          type = "weighted-forward"
          target_groups = [
            {
              target_group_key = "mytg1"
              weight = 1
            }
          ]
          stickiness = {
            enabled = true
            duration = 3600
          }
        }]
      conditions = [{
        path_pattern = {
          values = ["/*"]
        }
      }]
    } #End of myapp1-rule
  } #End of Rules Block
 }# End of my-https-listener Block
} # End of Listener Block

# Traget groups
target_groups = {
  mytg1 = {
    name = "mytg1"
    create_attachment = false 
    name_prefix = "mytg1-"
    target_type = "instance"
    protocol = "HTTP"
    port = 80
    deregistration_delay = 10
    load_balancing_cross_zone_enabled = false
    protocol_version = "HTTP1"
    health_check = {
      enabled = true
      interval = 30
      path = "/app1/index.html"
      port = "traffic-port"
      healthy_threshold = 3
      unhealthy_threshold = 3
      protocol = "HTTP"
      matcher = "200-399"
    } # End of Health Check Block
    tags = local.common_tags
  } # End of Target Group-1: mytg1
} # End of Target Groups
tags = local.common_tags
} # End of ALB Module