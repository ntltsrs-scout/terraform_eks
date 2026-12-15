output "ebs_csi_helm_metadata" {
  description = "The metadata of the Helm release for the EBS CSI driver."
  value       = helm_release.ebs_csi_driver.metadata
}  