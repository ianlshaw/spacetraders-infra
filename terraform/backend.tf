terraform {
  backend "s3" {
    bucket         = "spacetraders-terraform-state-246527059218-eu-west-2-an"
    key            = "terraform.tfstate"
    region         = "eu-west-2"
    use_lockfile   = true   # Native S3 state locking
    encrypt        = true   # Server-side encryption
  }
}

