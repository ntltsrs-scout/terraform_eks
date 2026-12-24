resource "kubernetes_job_v1" "irsa-demo-job" {
    metadata {
        name = "irsa-demo-job"
    }
    spec {
        template {
            metadata {
                labels = {
                    app = "irsa-demo-job"
                }
            }
            spec {
                service_account_name = kubernetes_service_account_v1.myapp1_service_account.metadata[0].name
                container {
                    name  = "irsa-demo-container"
                    image = "busybox"
                    command = ["sh", "-c", "echo Hello, Kubernetes! && sleep 30"]
                }
                restart_policy = "Never"
            }
        }
        backoff_limit = 4
    }
    wait_for_completion = true
}