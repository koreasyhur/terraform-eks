output "cluster_name" {
  value = local.cluster_name
}

output "nginx_namespace" {
  value = kubernetes_namespace.app.metadata[0].name
}

output "nginx_ingress_hostname" {
  value = try(kubernetes_ingress_v1.nginx.status[0].load_balancer[0].ingress[0].hostname, null)
}
