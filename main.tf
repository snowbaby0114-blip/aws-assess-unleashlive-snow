
module "cognito" {
  source     = "./cognito"
  test_email = var.test_email
}

module "us_stack" {
  source             = "./modules/regional_stack"
  region             = "us-east-1"
  cognito_issuer     = module.cognito.issuer
  cognito_client_id  = module.cognito.client_id
  email              = var.test_email
  repo               = var.repo_url
}

module "eu_stack" {
  source             = "./modules/regional_stack"
  region             = "eu-west-1"
  providers = {
    aws = aws.eu
  }
  cognito_issuer     = module.cognito.issuer
  cognito_client_id  = module.cognito.client_id
  email              = var.test_email
  repo               = var.repo_url
}
