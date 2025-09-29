variable "region" {
  type    = string
  default = "ap-northeast-1"
}

variable "aws_access_key" {
  type    = string
  default = "test"
}

variable "aws_secret_key" {
  type    = string
  default = "test"
}

variable "lambda_zip_path" {
  type    = string
  default = "lambda.zip"
}
