variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name."
  type        = string
}

variable "s3_key" {
  description = "Path/name of the file inside the bucket (e.g. 'folder/hello.txt')."
  type        = string
  default     = "hello.txt"
}

variable "file_content" {
  description = "Inline text content to write into the file."
  type        = string
  default     = "Hello from Terraform!"
}

# Uncomment if you prefer uploading a file from disk instead of inline content.
# variable "local_file_path" {
#   description = "Path to a local file to upload (e.g. './data/report.csv')."
#   type        = string
#   default     = "./myfile.txt"
# }

variable "content_type" {
  description = "MIME type of the file (e.g. text/plain, application/json, text/csv)."
  type        = string
  default     = "text/plain"
}

variable "tags" {
  description = "Tags to apply to all resources."
  type        = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "dev"
  }
}
