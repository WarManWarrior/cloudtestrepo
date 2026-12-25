# Remote state is intentionally a placeholder. Uncomment and provide the
# bucket/table through the generated CD workflow variables before apply.
#
# terraform {
#   backend "s3" {
#     bucket         = "REPLACE_WITH_TF_STATE_BUCKET"
#     key            = "cloudforge/ENVIRONMENT/terraform.tfstate"
#     region         = "REPLACE_WITH_AWS_REGION"
#     dynamodb_table = "REPLACE_WITH_TF_STATE_LOCK_TABLE"
#     encrypt        = true
#   }
# }
