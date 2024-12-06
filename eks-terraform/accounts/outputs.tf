output "role_arns" {
  value = [for role in aws_iam_role.personal_account_role : role.arn]
}
