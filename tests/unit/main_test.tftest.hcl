# Unit Tests — tf-molecule-apigateway-rest-api-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:      terraform test -test-directory=tests/unit
# Run verbose:   terraform test -test-directory=tests/unit -verbose
#
# Assertions are limited to plan-KNOWN values (tf-label id, the `enabled`
# flag, input pass-throughs). Computed values such as the REST API id or
# ARNs are unknown under a mock provider and must not be asserted on.

mock_provider "aws" {}

variables {
  # tf-label context
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # Module-required inputs
  path_part                  = "orders"
  integration_uri            = "arn:aws:apigateway:us-east-1:lambda:path/2015-03-31/functions/arn:aws:lambda:us-east-1:123456789012:function:eg-test-thing/invocations"
  access_log_destination_arn = "arn:aws:logs:us-east-1:123456789012:log-group:/aws/apigateway/eg-test-thing"
}

# ---------------------------------------------------------------------------
# Test: module is enabled by default and wires the API Gateway stack
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should be enabled by default"
  }

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "tf-label id should be 'eg-test-thing' from namespace-stage-name"
  }

  # The composed resource atom is enabled along with the molecule.
  assert {
    condition     = module.resource.enabled == true
    error_message = "resource atom should be enabled when the molecule is enabled"
  }
}
