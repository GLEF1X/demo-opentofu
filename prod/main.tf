terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }

}

resource "null_resource" "monitoring_alerts" {
  triggers = {
    environment = "prod"
    alert_email = "oncall@example.com"
  }
}

resource "null_resource" "prod_healthcheck" {
  triggers = {
    interval = "30s"
  }
}
