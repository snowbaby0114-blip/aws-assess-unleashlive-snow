
variable "test_email" {
  type = string
}

resource "aws_cognito_user_pool" "pool" {
  name = "unleash-assessment-pool"
}

resource "aws_cognito_user_pool_client" "client" {
  name         = "assessment-client"
  user_pool_id = aws_cognito_user_pool.pool.id
  generate_secret = false
}

output "issuer" {
  value = aws_cognito_user_pool.pool.endpoint
}

output "client_id" {
  value = aws_cognito_user_pool_client.client.id
}
