resource "aws_iam_user" "llmops-eng" {
  name = "llmops-user"
}

resource "aws_iam_user_policy_attachment" "admin" {
  user       = aws_iam_user.llmops-eng.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_access_key" "llmops" {
  user = aws_iam_user.llmops-eng.name
}