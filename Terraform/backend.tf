terraform {
  backend "s3" {
    bucket       = "mazhi-tuzhi-bucket"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}