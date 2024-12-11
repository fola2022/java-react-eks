terraform {
  backend "s3" {
    bucket         = "myuser1-terraform-bucket"
    key            = "java-react-app-assessment/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-db-lock"
  }
}

