terraform {
  backend "s3" {
    bucket       = "jkandler-terraform-state"
    key          = "dockpost-site/terraform.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
