resource "aws_s3_bucket" "knowledge_base" {
  bucket = "llmops-it-support-knowledge-base"

  tags = {
    Name        = "Knowledge Base"
    Environment = "production"
    Project     = "LLMOps"
  }
}

resource "aws_s3_bucket_versioning" "knowledge_versioning" {
  bucket = aws_s3_bucket.knowledge_base.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "knowledge_encryption" {
  bucket = aws_s3_bucket.knowledge_base.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}