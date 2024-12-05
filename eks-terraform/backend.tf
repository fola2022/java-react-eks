terraform {
  backend "s3" {
    bucket         = "myuser1-terraform-bucket"       
    key            = "terraform/state"  
    region         = "us-east-1"        
    encrypt        = true               
    dynamodb_table = "terraform-lock"   
  }
}
