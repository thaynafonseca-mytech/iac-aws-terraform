terraform {
  source = "git@gitlab.grupomytec.com.br:mytech/internal/devops/aws-terraform-modules.git//load-balancer/alb?ref=main"
}

include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "vpc" {
  path   = find_in_parent_folders("_common_deps/vpc.hcl")
  expose = true
}

include "vars" {
  path   = find_in_parent_folders("vars.hcl")
  expose = true
}

locals {
  name = basename(get_terragrunt_dir())
}

inputs = {
  name    = local.name
  vpc_id  = dependency.vpc.outputs.vpc_id
  subnets = dependency.vpc.outputs.public_subnets
  
  listeners = {
    http = {
      port     = 80
      protocol = "HTTP"
      redirect = {
        port        = "443"
        protocol    = "HTTPS"
        status_code = "HTTP_301"
      }
    }
    
    https = {
      port            = 443
      protocol        = "HTTPS"
      certificate_arn = include.vars.locals.certificate_arn
      fixed_response = {
        message_body = "{\"message\": \"unauthorized\"}"
        status_code  = 403
        content_type = "application/json"
      }
    }
  }
  
  security_group_ingress_rules = {
    http = {
      from_port   = 80
      to_port     = 80
      ip_protocol = "TCP"
      description = "HTTP Access"
      cidr_ipv4   = "0.0.0.0/0"
    }
    https = {
      from_port   = 443
      to_port     = 443
      ip_protocol = "TCP"
      description = "HTTPS Access"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
  
  security_group_egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
}
