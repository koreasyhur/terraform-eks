variable "region" {
  type    = string
  default = "ap-northeast-2"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "project_name" {
  type    = string
  default = "eks-platform"
}

variable "app_namespace" {
  type    = string
  default = "app"
}

variable "aws_load_balancer_controller_chart_version" {
  type    = string
  default = "1.14.0"
}

variable "cluster_autoscaler_chart_version" {
  type    = string
  default = "9.56.0"
}

variable "cluster_autoscaler_image_tag" {
  type        = string
  description = "Must match the Kubernetes/EKS minor version. Example: EKS 1.33 -> v1.33.x"
}

variable "nginx_image" {
  type    = string
  default = "nginx:1.27"
}

variable "nginx_replica_count" {
  type    = number
  default = 2
}

variable "ingress_host" {
  type        = string
  description = "DNS host name for the ALB ingress rule"
}

variable "ingress_annotations" {
  type        = map(string)
  description = "Additional ALB ingress annotations"
  default     = {}
}

variable "acm_certificate_arn" {
  type        = string
  description = "ACM certificate ARN for ALB HTTPS listener"

  validation {
    condition     = can(regex("^arn:aws:acm:", var.acm_certificate_arn))
    error_message = "acm_certificate_arn must be a valid ACM ARN."
  }
}

variable "remote_state_bucket" {
  type = string
}

variable "remote_state_key" {
  type = string
}
