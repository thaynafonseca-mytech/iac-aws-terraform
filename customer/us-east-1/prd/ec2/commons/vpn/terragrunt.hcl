terraform {
  source = "git@gitlab.grupomytec.com.br:mytech/internal/devops/aws-terraform-modules.git//ec2/instance?ref=main"
}

include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "vpc" {
  path   = find_in_parent_folders("_common_deps/vpc.hcl")
  expose = true
}

locals {
  name = basename(get_terragrunt_dir())
}

inputs = {
  name = local.name
  
  instance_type = "t3.micro"
  ami_id        = "ami-0c02fb55956c7d316"  # Amazon Linux 2
  
  vpc_id    = dependency.vpc.outputs.vpc_id
  subnet_id = dependency.vpc.outputs.public_subnets[0]
  
  associate_public_ip_address = true
  
  security_group_rules = {
    ssh = {
      type        = "ingress"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]  # ALTERAR: seu IP público
    }
    vpn = {
      type        = "ingress"
      from_port   = 1194
      to_port     = 1194
      protocol    = "udp"
      cidr_blocks = ["0.0.0.0/0"]
    }
    egress = {
      type        = "egress"
      from_port   = 0
      to_port     = 65535
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
  
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y openvpn easy-rsa
    # Configuração OpenVPN aqui
  EOF
}
