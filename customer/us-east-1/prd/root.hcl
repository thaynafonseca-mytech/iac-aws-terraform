locals {
  config = try(read_terragrunt_config(find_in_parent_folders("config.hcl")).locals, {})
  aws_profile = lookup(local.config, "aws_profile", "")

  root_path = find_in_parent_folders("root.hcl")
  root_dir  = dirname(local.root_path)

  account_alias = basename(dirname(dirname(local.root_dir)))
  region        = basename(dirname(local.root_dir))
  env           = basename(local.root_dir)
  account_id    = "123456789012" # ALTERAR: seu Account ID

  system_tags_tmp = {
    Environment = local.env
    ManagedBy   = "Terraform"
  }
}

inputs = {
  system_tags = {
    for k, v in local.system_tags_tmp :
    k => v if v != null
  }
}

terragrunt_version_constraint = ">= 0.50"
terraform_version_constraint  = ">= 1.6"

generate "backend" {
  path      = "backend.tf"
  if_exists = "overwrite"
  contents  = <<-EOF
  terraform {
      backend "s3" {}
  }
  EOF
}

remote_state {
  backend = "s3"
  config = {
    bucket         = "terraform-tfstate-${local.account_alias}"
    dynamodb_table = "terraform-lock-${local.account_alias}"
    key            = "${local.region}/${local.env}/${path_relative_to_include()}/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    profile        = local.aws_profile
  }
}

terraform {
  extra_arguments "args" {
    commands = get_terraform_commands_that_need_vars()
    env_vars = {
      TF_VAR_env          = local.env
      TF_VAR_region       = local.region
      AWS_SDK_LOAD_CONFIG = "1"
      AWS_PROFILE         = local.aws_profile
    }
  }
}
