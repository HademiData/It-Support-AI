output "access_key_id" {
  value = aws_iam_access_key.llmops.id
}

output "secret_access_key" {
  value     = aws_iam_access_key.llmops.secret
  sensitive = true
}

output "bucket_name" {
  value = aws_s3_bucket.knowledge_base.bucket
}

output "ecr_repository_url" {
  value = aws_ecr_repository.chatbot.repository_url
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.feedback.name
}