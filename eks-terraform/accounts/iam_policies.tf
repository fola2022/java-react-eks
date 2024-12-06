resource "aws_iam_policy" "eks_access_policy" {
  name        = "eks-access-policy"
  description = "EKS access permissions for personal accounts"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = [
          "eks:DescribeCluster",
          "eks:AccessKubernetesApi"
        ],
        Effect   = "Allow",
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_policy" {
  count      = length(var.account_ids)
  role       = aws_iam_role.personal_account_role[count.index].name
  policy_arn = aws_iam_policy.eks_access_policy.arn
}
