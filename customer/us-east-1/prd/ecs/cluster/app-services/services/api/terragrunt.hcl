terraform {
  source = "git@gitlab.grupomytec.com.br:mytech/internal/devops/aws-terraform-modules.git//ecs/service?ref=main"
}

include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "vpc" {
  path   = find_in_parent_folders("_common_deps/vpc.hcl")
  expose = true
}

dependency "cluster" {
  config_path = "../../"
  mock_outputs = {
    arn  = "arn:aws:ecs:sa-east-1:123456789012:cluster/mock-cluster"
    name = "mock-cluster"
  }
}

locals {
  name = basename(get_terragrunt_dir())
}

inputs = {
  name = local.name
  
  cluster_arn = dependency.cluster.outputs.arn
  
  cpu    = 256
  memory = 512
  
  container_port = 3000
  
  vpc_id     = dependency.vpc.outputs.vpc_id
  subnet_ids = dependency.vpc.outputs.private_subnets
  
  environment = [
    {
      name  = "NODE_ENV"
      value = "production"
    }
  ]
}
