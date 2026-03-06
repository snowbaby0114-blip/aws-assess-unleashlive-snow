
resource "aws_dynamodb_table" "logs" {
  name         = "GreetingLogs-${var.region}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_lambda_function" "greeter" {
  function_name = "greeter-${var.region}"
  runtime       = "python3.11"
  handler       = "index.handler"
  role          = aws_iam_role.lambda_exec.arn
  filename      = "lambda_greeter.zip"
}

resource "aws_iam_role" "lambda_exec" {
  name = "lambda_exec_role_${var.region}"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })
}
