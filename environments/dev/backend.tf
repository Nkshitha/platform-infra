terraform {
  backend "s3" {
    bucket       = "nikshitha-tfstate-392641313133-ap-southeast-2"
    key          = "dev/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
