terraform {
  backend "s3" {
    bucket = "ikku01"
    region = "us-east-1"
    key = "terraform.state"
    use_lockfile = true

  }
}