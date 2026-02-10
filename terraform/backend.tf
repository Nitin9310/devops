terraform {
  backend "s3" {
    bucket       = "my-terraform-state-93108823413"
    key          = "env/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}


