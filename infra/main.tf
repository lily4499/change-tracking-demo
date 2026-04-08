terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

locals {
  environment = "dev"
}

resource "local_file" "infrastructure_record" {
  filename = "${path.module}/infrastructure-${local.environment}.txt"
  content  = "Project: ${var.project_name}\nEnvironment: ${local.environment}\nManaged by Terraform\n"
}
