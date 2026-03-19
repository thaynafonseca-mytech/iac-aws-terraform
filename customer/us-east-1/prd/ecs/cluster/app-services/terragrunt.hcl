terraform {
  source = "git@gitlab.grupomytec.com.br:mytech/internal/devops/aws-terraform-modules.git//ecs/cluster?ref=main"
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
  
  capacity_providers = ["FARGATE", "FARGATE_SPOT"]
  
  default_capacity_provider_strategy = [
    {
      capacity_provider = "FARGATE_SPOT"
      weight           = 1
      base            = 0
    }
  ]
}
