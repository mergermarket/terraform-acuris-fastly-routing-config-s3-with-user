# defaults

provider "aws" {
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  skip_region_validation      = true
  max_retries                 = 1
  access_key                  = "a"
  secret_key                  = "a"
  region                      = "eu-west-1"
}

variable "defaults_s3_bucket_name" {}
variable "defaults_user_name" {}

module "defaults" {
  source         = "../.."
  s3_bucket_name = var.defaults_s3_bucket_name
  user_name      = var.defaults_user_name
}
