terraform {
  backend "s3" {
    bucket         = var.s3_bucket_name
    key            = var.s3_bucket_key
    region         = var.region
    encrypt        = var.s3_bucket_encrypt
    dynamodb_table = var.dynamodb_table_name
  }
}
