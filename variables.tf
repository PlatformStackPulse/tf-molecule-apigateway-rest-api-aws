variable "description" {
  description = "Description of the REST API"
  type        = string
  default     = null
}

variable "endpoint_type" {
  description = "Endpoint type (REGIONAL, EDGE, PRIVATE)"
  type        = string
  default     = "REGIONAL"
}

variable "path_part" {
  description = "Path part for the API resource"
  type        = string
}

variable "http_method" {
  description = "HTTP method (GET, POST, PUT, DELETE, ANY)"
  type        = string
  default     = "ANY"
}

variable "authorization" {
  description = "Authorization type (NONE, AWS_IAM, CUSTOM, COGNITO_USER_POOLS)"
  type        = string
  default     = "NONE"
}

variable "integration_type" {
  description = "Integration type (AWS_PROXY, HTTP_PROXY, MOCK, AWS, HTTP)"
  type        = string
  default     = "AWS_PROXY"
}

variable "integration_http_method" {
  description = "HTTP method for the integration"
  type        = string
  default     = "POST"
}

variable "integration_uri" {
  description = "URI of the integration target (e.g., Lambda invoke ARN)"
  type        = string
}

variable "stage_name" {
  description = "Name of the deployment stage"
  type        = string
  default     = "v1"
}

variable "deployment_triggers" {
  description = "Map of triggers to force redeployment"
  type        = map(string)
  default     = null
}

variable "access_log_destination_arn" {
  description = "ARN of the CloudWatch log group for access logging"
  type        = string
}
