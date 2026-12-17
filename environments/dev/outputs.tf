output "vpc_id" { value = module.vpc.vpc_id }
output "public_subnet_ids" { value = module.vpc.public_subnet_ids }
output "private_subnet_ids" { value = module.vpc.private_subnet_ids }

output "ecr_repository_url" {
  value = module.ecr.repository_url
}

output "ecr_registry" {
  value = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com"
}

output "github_actions_role_arn" { value = module.iam.github_actions_role_arn }

output "tf_plan_role_arn" { value = module.iam.tf_plan_role_arn }
