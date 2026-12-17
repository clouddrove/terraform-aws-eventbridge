provider "aws" {
  region = "us-east-1"
}

module "eventbridge" {
  source = "../../"

  name               = "orders"
  environment        = "test"
  label_order        = ["name", "environment"]
  kms_key_identifier = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"

  bus_log_config = {
    level          = "INFO"
    include_detail = "FULL"
  }

  create_endpoints = true
  endpoints = {
    orders = {
      event_bus_arns = [
        "arn:aws:events:us-east-1:123456789012:event-bus/orders-primary",
        "arn:aws:events:us-west-2:123456789012:event-bus/orders-secondary"
      ]
      primary_health_check_arn = "arn:aws:route53:::healthcheck/12345678-1234-1234-1234-123456789012"
      secondary_region         = "us-west-2"
      role_arn                 = "arn:aws:iam::123456789012:role/eventbridge-replication-role"
      replication_state        = "ENABLED"
    }
  }
}
