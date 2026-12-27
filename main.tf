# Molecule: API Gateway REST API with Resource, Method, Integration, Deployment, Stage
module "rest_api" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-apigateway-rest-api-aws.git?ref=v1.1.0"

  context       = module.this.context
  description   = var.description
  endpoint_type = var.endpoint_type
}

module "resource" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-apigateway-resource-aws.git?ref=v1.1.0"

  context     = module.this.context
  rest_api_id = module.rest_api.id
  parent_id   = module.rest_api.root_resource_id
  path_part   = var.path_part

  depends_on = [module.rest_api]
}

module "method" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-apigateway-method-aws.git?ref=v1.1.0"

  context       = module.this.context
  rest_api_id   = module.rest_api.id
  resource_id   = module.resource.id
  http_method   = var.http_method
  authorization = var.authorization

  depends_on = [module.resource]
}

module "integration" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-apigateway-integration-aws.git?ref=v1.1.0"

  context                 = module.this.context
  rest_api_id             = module.rest_api.id
  resource_id             = module.resource.id
  http_method             = module.method.http_method
  integration_type        = var.integration_type
  integration_http_method = var.integration_http_method
  uri                     = var.integration_uri

  depends_on = [module.method]
}

module "deployment" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-apigateway-deployment-aws.git?ref=v1.1.0"

  context     = module.this.context
  rest_api_id = module.rest_api.id
  triggers    = var.deployment_triggers

  depends_on = [module.integration]
}

module "stage" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-apigateway-stage-aws.git?ref=v1.1.0"

  context                    = module.this.context
  rest_api_id                = module.rest_api.id
  deployment_id              = module.deployment.id
  stage_name                 = var.stage_name
  access_log_destination_arn = var.access_log_destination_arn

  depends_on = [module.deployment]
}
