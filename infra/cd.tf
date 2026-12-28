data "aws_iam_role" "gha" {
  name = "gha-eks-capstone"
}

resource "aws_iam_role_policy" "gha_eks" {
  name = "eks-describe"
  role = data.aws_iam_role.gha.name
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{ Effect = "Allow", Action = "eks:DescribeCluster",
      Resource = aws_eks_cluster.main.arn }]
  })
}

resource "aws_eks_access_entry" "gha" {
  cluster_name  = aws_eks_cluster.main.name
  principal_arn = data.aws_iam_role.gha.arn
}

resource "aws_eks_access_policy_association" "gha" {
  cluster_name  = aws_eks_cluster.main.name
  principal_arn = aws_eks_access_entry.gha.principal_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSEditPolicy"
  access_scope {
    type       = "namespace"
    namespaces = ["demo"]
  }
}
