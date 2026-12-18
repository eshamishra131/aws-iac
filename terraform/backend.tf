terraform {
  backend "s3" {
    key          = "iac/terraform.tfstate"
    encrypt      = true
    use_lockfile = true
  }
}
