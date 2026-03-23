# Bucket S3 para armazenamento 
resource "aws_s3_bucket" "app_storage" {
  bucket = "app-storage-${random_string.bucket_suffix.result}"
  tags   = { Name = "Application Storage" }
}

# Gerador de string aleatória para garantir nome único do bucket 
resource "random_string" "bucket_suffix" {
  length  = 8
  special = false
  upper   = false
}

# ACL do bucket 
resource "aws_s3_bucket_ownership_controls" "app_storage" {
  bucket = aws_s3_bucket.app_storage.id
  rule { object_ownership = "BucketOwnerEnforced" }
}

# Política para tornar o bucket privado 
resource "aws_s3_bucket_public_access_block" "app_storage" {
  bucket                  = aws_s3_bucket.app_storage.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Habilitar versionamento de objetos 
resource "aws_s3_bucket_versioning" "app_storage" {
  bucket = aws_s3_bucket.app_storage.id
  versioning_configuration { status = "Enabled" }
} 