terraform {
  backend "s3" {
    bucket       = "syhur-test"
    key          = "dev/02-platform/terraform.tfstate"
    region       = "ap-northeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
