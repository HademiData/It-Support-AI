resource "aws_ecr_repository" "chatbot" {

  name = "llmops-real-time-chatbot"

  image_scanning_configuration {
    scan_on_push = true
  }

  image_tag_mutability = "MUTABLE"

  tags = {
    Project = "LLMOps"
  }
}