variable "s3_bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "user_name" {
  description = "The name of the user - owner of the credentials with S3 bucket access"
  type        = string
}

# DEPRECATED, no longer used. Fastly is gone: this module no longer generates any VCL. Kept (optional) only so that
# callers can bump to this version without editing their arguments in the same step; remove them from your call.
variable "vcl_recv_condition" {
  description = "DEPRECATED - ignored"
  type        = string
  default     = null
}

variable "backend_name" {
  description = "DEPRECATED - ignored"
  type        = string
  default     = null
}
