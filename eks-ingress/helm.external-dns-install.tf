resource "helm_release" "external_dns" {
  depends_on = [aws_iam_role.external_dns_iam_role, aws_iam_role_policy_attachment.external_dns_iam_role_policy_attachment]
  name       = "external-dns"
  repository = "https://kubernetes-sigs.github.io/external-dns/"
  chart      = "external-dns"
  namespace  = "default"

  set {
    name  = "image.repository"
    value = "k8s.gcr.io/external-dns/external-dns"
  }

  set {
    name  = "serviceAccount.create"
    value = "true"
  }

  set {
    name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
    value = aws_iam_role.external_dns_iam_role.arn
  }

  set {
    name  = "provider"
    value = "aws"
  }

  set {
    name  = "policy"
    value = "sync"
  }
}

output "external_dns_helm_metadata" {
  description = "The Helm metadata for the External DNS."
  value       = helm_release.external_dns.metadata
}