resource "aws_s3_bucket" "s3" {
  bucket = var.bucket
  region = var.region
}
