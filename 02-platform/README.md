# Improved EKS platform Terraform

## What changed
- provider auth `exec.api_version` updated to `client.authentication.k8s.io/v1`
- removed unused `aws_eks_cluster_auth` data source
- split code by concern: providers / data / controllers / app
- converted Helm `set` blocks to `values = [yamlencode(...)]` for maintainability
- added controller resources and `wait/timeout`
- added autoscaler `extraArgs`
- added rolling update strategy, pod anti-affinity, labels, and explicit image variable for nginx
- made ingress host mandatory so the ALB rule is not a catch-all by default
- added extra ingress annotations map for future tuning

## Before apply
1. Set `cluster_autoscaler_image_tag` to the same minor version as your EKS cluster.
2. Make sure infra remote state exposes at least these outputs:
   - `cluster_name`
   - `vpc_id`
   - `alb_controller_role_arn`
   - `cluster_autoscaler_role_arn`
3. Make sure subnet and node group tags required by ALB Controller / Cluster Autoscaler are already present in the infra layer.
4. Copy `terraform.tfvars.example` to `terraform.tfvars` and fill in real values.

## Suggested commands
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
