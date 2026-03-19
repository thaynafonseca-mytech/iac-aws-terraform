dependency "alb" {
  config_path = "${get_parent_terragrunt_dir()}/../load-balancer/alb/public/services"
  mock_outputs = {
    security_group_id = "sg-123456789"
    arn               = "arn:aws:elasticloadbalancing:sa-east-1:123456789012:loadbalancer/app/mock/1234567890123456"
    zone_id           = "Z35SXDOTRQ7X7K"
    dns_name          = "mock-123456789.sa-east-1.elb.amazonaws.com"
    listeners = {
      http = {
        arn = "arn:aws:elasticloadbalancing:sa-east-1:123456789012:listener/app/mock/1234567890123456/1234567890123456"
      }
      https = {
        arn = "arn:aws:elasticloadbalancing:sa-east-1:123456789012:listener/app/mock/1234567890123456/1234567890123456"
      }
    }
  }
}
