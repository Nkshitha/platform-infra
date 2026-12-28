# platform-infra

Terraform for the platform-api AWS foundation (VPC, ECR, IAM, GitHub OIDC), deployed
only through a reviewed pull-request pipeline. No long-lived AWS keys exist anywhere.

## Layout

    environments/dev/   root module: backend, providers, module calls, own state
    modules/vpc/        VPC, 2 public + 2 private subnets, IGW, route tables (no NAT, zero cost)
    modules/ecr/        image repository: scan on push, lifecycle policy
    modules/iam/        GitHub OIDC provider and the CI roles
    .github/workflows/  the pipeline described below

## Pipeline

    Pull request                          Merge to main
    ------------                          -------------
    fmt + validate + IaC scan             fmt + validate + IaC scan
            |                                     |
    plan (read-only role)                 plan, saved as an artifact
            |                                     |
    plan posted as PR comment             plan shown in the run summary
            |                                     |
    reviewer reads it, merges             approval gate (GitHub Environment "dev")
                                                  |
                                          apply the SAME saved plan (apply role)

    Scheduled (weekdays): read-only plan; any difference opens a GitHub issue (drift alert).

## The Terraform CI roles

| | Plan role | Apply role |
|---|---|---|
| Assumed by | pull requests, main, schedule | only jobs in the protected Environment "dev" |
| Permissions | AWS ReadOnlyAccess | read-only plus write access to this stack only |
| State access | read-only (plan runs with -lock=false) | read and write on the dev state key |
| Can change infrastructure | no | yes |

Both are assumed through GitHub OIDC (a third role, scoped to ECR push, serves the platform-api pipeline). The trust policies pin the repository by its immutable
owner and repo IDs (not just its name), so a renamed or recreated repo cannot inherit access.

## Why the apply role cannot edit itself

The apply role's IAM write permissions are limited to the two CI roles it manages
(plan and the app's ECR push role) and the OIDC provider. It is deliberately not in that
list. A role that can rewrite its own policy can grant itself administrator access through
a single bad merge, which would make every other restriction meaningless. Changes to the
apply role itself are therefore made by a human with admin credentials, outside the pipeline.

## Guard rails

- Branch protection on main: pull request and passing checks required, no force pushes
- The Environment "dev" restricts deployments to main and requires a reviewer
- Applies are serialized (concurrency group) and use the reviewed plan file
- Remote state: S3 with versioning, encryption, public access blocked, native locking
- Third-party actions are pinned to commit SHAs and kept current by Dependabot

## Operating notes

- Bootstrap (once, with admin credentials): state bucket, then terraform apply for the CI roles
- Everything in this stack is free-tier or free; there is no NAT gateway, ECS or load balancer
- Drift issues are closed by re-applying (or by reverting the manual change)
