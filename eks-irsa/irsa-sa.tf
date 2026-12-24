resource "kubernetes_service_account_v1" "myapp1_service_account" {
  depends_on = [aws_iam_role_policy_attachment.irsa_iam_role_policy_attachment]
  metadata {
    name      = "myapp1-service-account"
    namespace = "default"
    annotations = {
      "eks.amazonaws.com/role-arn" = aws_iam_role.irsa_iam_role.arn
    }
  }
}