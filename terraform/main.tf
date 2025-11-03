module "backend" {
  source = "./backend"
}

module "network" {
  source = "./network"
}

module "eks" {
  source = "./eks"
}

module "iam" {
  source = "./iam"
}

module "secrets" {
  source = "./secrets"
}

module "dynamodb" {
  source = "./dynamodb"
}
