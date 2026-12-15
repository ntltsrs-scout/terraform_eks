output "lbc_helm_metadata" {
  description = "The Helm metadata for the AWS Load Balancer Controller."
  value       = helm_release.loadbalancer_controller.metadata
}