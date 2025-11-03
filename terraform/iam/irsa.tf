resource "aws_iam_policy" "dynamo_access" {
  name        = "DynamoDBAccessPolicy"
  description = "Least privilege access to DynamoDB"
  policy      = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect   = "Allow",
      Action   = ["dynamodb:GetItem", "dynamodb:PutItem"],
      Resource = "arn:aws:dynamodb:us-east-1:123456789012:table/my-todo-table"
    }]
  })
}

module "irsa" {
  source = "terraform-aws-modules/iam/aws//modules/iam-role-for-service-accounts-eks"
  role_name = "app-irsa-role"
  attach_policy_json = true
  policy_json = aws_iam_policy.dynamo_access.policy
  oidc_providers = {
    main = {
      provider_arn = module.eks.oidc_provider_arn
      namespace_service_accounts = ["default:app"]
    }
  }
}
