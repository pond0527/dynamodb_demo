terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.60"
    }
  }
  required_version = ">= 1.2"
}

provider "aws" {
  region                      = var.region
  access_key                  = var.aws_access_key
  secret_key                  = var.aws_secret_key
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    dynamodb    = "http://localhost:4566"
    sqs         = "http://localhost:4566"
    lambda      = "http://localhost:4566"
    events      = "http://localhost:4566"
    sts         = "http://localhost:4566"
    iam         = "http://localhost:4566"
    # 無料版では使用不可 
    #pipes  = "http://localhost:4566"
  }
}
