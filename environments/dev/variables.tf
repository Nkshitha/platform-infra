variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  type    = string
  default = "platform-api"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "azs" {
  type    = list(string)
  default = ["ap-southeast-2a", "ap-southeast-2b"]
}

variable "public_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  type    = list(string)
  default = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "github_repo" {
  type    = string
  default = "Nkshitha@63070586/platform-api@1373252742"
}

variable "github_infra_repo" {
  type    = string
  default = "Nkshitha@63070586/platform-infra@1499460410"
}

variable "state_bucket" {
  type    = string
  default = "nikshitha-tfstate-392641313133-ap-southeast-2"
}
