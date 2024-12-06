variable "account_ids" {
  description = "List of AWS account IDs allowed to access EKS"
  type        = list(string)
}
