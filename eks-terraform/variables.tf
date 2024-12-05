variable "cidr_block" {
    type = string
}

variable "instance_tenancy" {
    type = string 
}

variable "enable_dns_hostnames" {
    type = bool  
}

variable "tag" {
    type = string
}

variable "region" {
 type = string  
}

variable "cluster_name" {
    type = string  
}

variable "cluster_role_name" {
    type = string 
}

variable "az_count" {
    type = number  
}

variable "node_group_name" {
    type = string  
}

variable "instance_types" {
    type = list(string)
}

variable "capacity_type" {
    type = string
}

variable "desired_size" {
    type = number  
}

variable "max_size" {
    type = number
}

variable "max_unavailable" {
    type = number
}

variable "min_size" {
    type = number  
}

variable "worker_node_iam_role_name" {
   type = string  
}

variable "addons" {
  type = list(map(string))
}

variable "chart_version" {
    type        = string
    description = "The exact chart version of helm chart"  
}

variable "custom_values" {
    type        = string
    description = "file path to custom helm values file"  
}

variable "cluster_version" {
  type = string  
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket used for Terraform backend"
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking"
}

variable "s3_bucket_key" {
  description = "Path to the state file in the S3 bucket"
  default     = "terraform/state"
}

variable "s3_bucket_encrypt" {
  description = "Enable server-side encryption for the S3 bucket"
  default     = true
}