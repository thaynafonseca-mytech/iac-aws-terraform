dependency "vpc" {
  config_path = "${get_parent_terragrunt_dir()}/../vpc/main"
  mock_outputs = {
    vpc_id             = "vpc-12345678"
    private_subnets    = ["subnet-12345678", "subnet-87654321"]
    public_subnets     = ["subnet-11111111", "subnet-22222222"]
    database_subnets   = ["subnet-33333333", "subnet-44444444"]
    cidr_block         = "10.0.0.0/16"
  }
}
