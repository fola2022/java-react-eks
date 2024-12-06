resource "aws_iam_role" "personal_account_role" {
  count = length(var.account_ids)

  name = "eks-role-for-account-${var.account_ids[count.index]}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          AWS = "arn:aws:iam::${var.account_ids[count.index]}:root"
        },
        Action = "sts:AssumeRole"
      }
    ]
  })
}
