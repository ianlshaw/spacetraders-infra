variable "bucket_name" {
  description = "Name of the S3 bucket the instance can read/write"
  type        = string
  default     = "go-spacetraders-state"
}

variable "role_name" {
  description = "IAM role name"
  type        = string
  default     = "spacetraders-bucket-and-secrets"
}

variable "SecretsManagerRegion" {
  description = "Region the secrets exist in"
  type        = string
  default     = "eu-west-2"
}

variable "SecretsManagerAccount" {
  description = "Account the secrets exist in"
  type        = string
  default     = "246527059218"
}
