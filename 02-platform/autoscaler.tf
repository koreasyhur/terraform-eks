resource "kubernetes_service_account" "cluster_autoscaler" {
  metadata {
    name      = "cluster-autoscaler"
    namespace = "kube-system"

    annotations = {
      "eks.amazonaws.com/role-arn" = data.terraform_remote_state.infra.outputs.cluster_autoscaler_role_arn
    }

    labels = merge(local.common_labels, {
      "app.kubernetes.io/name" = "cluster-autoscaler"
    })
  }
}

resource "helm_release" "cluster_autoscaler" {
  name       = "cluster-autoscaler"
  repository = "https://kubernetes.github.io/autoscaler"
  chart      = "cluster-autoscaler"
  namespace  = "kube-system"
  version    = var.cluster_autoscaler_chart_version

  wait             = true
  timeout          = 600
  create_namespace = false

  values = [
    yamlencode({
      autoDiscovery = {
        clusterName = local.cluster_name
      }

      awsRegion = var.region

      rbac = {
        serviceAccount = {
          create = false
          name   = kubernetes_service_account.cluster_autoscaler.metadata[0].name
        }
      }

      image = {
        tag = var.cluster_autoscaler_image_tag
      }

      extraArgs = {
        skip-nodes-with-local-storage = false
        skip-nodes-with-system-pods   = false
        balance-similar-node-groups   = true
        expander                      = "least-waste"
      }

      resources = {
        requests = {
          cpu    = "100m"
          memory = "300Mi"
        }
        limits = {
          cpu    = "300m"
          memory = "600Mi"
        }
      }
    })
  ]

  depends_on = [kubernetes_service_account.cluster_autoscaler]
}
