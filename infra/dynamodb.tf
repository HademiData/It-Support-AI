resource "aws_dynamodb_table" "feedback" {

  name         = "llmops-feedback-log"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "feedback_id"
  attribute {
    name = "feedback_id"
    type = "S"
  }
  
  tags = {
    Project = "LLMOps"
  }
}