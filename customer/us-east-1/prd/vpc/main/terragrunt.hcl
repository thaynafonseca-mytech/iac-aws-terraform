terraform {
  source = "git@gitlab.grupomytec.com.br:mytech/internal/devops/aws-terraform-modules.git//vpc/vpc?ref=main"
}

include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

locals {
  name = basename(get_terragrunt_dir())
}

inputs = {
  name = local.name
  
  cidr_block = "10.0.0.0/16"
  availability_zones = ["sa-east-1a", "sa-east-1b", "sa-east-1c"]
  
  private_subnets  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  public_subnets   = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
  database_subnets = ["10.0.201.0/24", "10.0.202.0/24", "10.0.203.0/24"]
  
  enable_nat_gateway = true
  single_nat_gateway = true
}
