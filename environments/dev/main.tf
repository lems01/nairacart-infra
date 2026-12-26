module "vpc" {
  source = "../../modules/vpc"

  name           = "nairacart-dev"
  vpc_cidr       = "10.0.0.0/16"
  azs            = ["eu-north-1a", "eu-north-1b"]
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  app_subnets    = ["10.0.11.0/24", "10.0.12.0/24"]
  db_subnets     = ["10.0.21.0/24", "10.0.22.0/24"]
}

module "web" {
  source = "../../modules/web"

  name              = "nairacart-dev"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  app_subnet_ids    = module.vpc.app_subnet_ids
}
