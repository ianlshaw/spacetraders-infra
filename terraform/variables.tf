variable "bucket_name" {
  description = "Name of the S3 bucket the instance can read/write"
  type        = string
  default     = "go-spacetraders-state"
}

variable "role_name" {
  description = "IAM role name"
  type        = string
  default     = "ec2-s3-rw-role"
}
