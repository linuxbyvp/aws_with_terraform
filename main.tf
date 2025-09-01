module "network" {
    source = "./modules/network"
    project = var.project
    environment = var.environment
    region = var.region
    vpc_cidr = var.vpc_cidr
    az_count = var.az_count
    single_nat_gateway = var.single_nat_gateway
}