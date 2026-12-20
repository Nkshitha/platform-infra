variable "project_name" { type = string }
variable "environment" { type = string }
variable "github_repo" { type = string }
variable "ecr_repository_arn" { type = string }
variable "infra_repo" {
  description = "platform-infra repo as it appears in the OIDC sub claim"
  type        = string
}
variable "state_bucket" { type = string }
