variable "bucket_name" {
  description = "The name of the S3 bucket, should be web server site (example: www.my-web)"
  type        = string
  validation {
    condition     = length(var.bucket_name) > 0
    error_message = "Bucket name must not be empty"
  }
}

variable "index_document" {
  description = "Path "
}

variable "access_key" {
    type = string
}
variable "secret_key" {
    type = string
}

variable "uploads_path" {
  description = "Path to the directory containing files to upload to S3"
  type        = string
  default     = "uploads"
}