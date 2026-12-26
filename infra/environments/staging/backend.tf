# The bucket, region and lock table belong to your AWS account, so they are
# passed to `terraform init -backend-config=...` by the CD workflow.
# For a local check without an account: terraform init -backend=false
terraform {
  backend "s3" {
    key     = "cloudforge/staging/terraform.tfstate"
    encrypt = true
  }
}
