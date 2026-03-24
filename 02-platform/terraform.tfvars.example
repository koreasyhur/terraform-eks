region              = "ap-northeast-2"
environment         = "dev"
project_name        = "eks-platform"
app_namespace       = "app"

remote_state_bucket = "my-tfstate-bucket"
remote_state_key    = "dev/01-infra/terraform.tfstate"

aws_load_balancer_controller_chart_version = "1.14.0"
cluster_autoscaler_chart_version           = "9.56.0"
cluster_autoscaler_image_tag               = "v1.33.0"

nginx_image         = "nginx:1.27"
nginx_replica_count = 2
ingress_host        = "nginx.example.com"

acm_certificate_arn = "arn:aws:acm:ap-northeast-2:123456789012:certificate/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

ingress_annotations = {
  "alb.ingress.kubernetes.io/load-balancer-attributes" = "routing.http2.enabled=true"
}
