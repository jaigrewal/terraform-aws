output "bucket_name" {
  description = "Name of the S3 bucket."
  value       = aws_s3_bucket.this.id
}

output "file_key" {
  description = "Key (path) of the file inside the bucket."
  value       = aws_s3_object.file.key
}

output "file_url" {
  description = "S3 URL of the uploaded file."
  value       = "s3://${aws_s3_bucket.this.id}/${aws_s3_object.file.key}"
}

output "file_etag" {
  description = "ETag (MD5 hash) of the file — changes when content changes."
  value       = aws_s3_object.file.etag
}
