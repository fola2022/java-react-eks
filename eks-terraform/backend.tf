terraform {
  backend "s3" {
    bucket         = "myuser1-terraform-bucket"
    key            = "${var.project_name}/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = var.dynamodb_table_name  
  }
}

