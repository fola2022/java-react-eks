module "vpc" {
  source               = "./vpc" 
  cidr_block           = var.cidr_block
  instance_tenancy     = var.instance_tenancy
  enable_dns_hostnames = var.enable_dns_hostnames
  az_count             = var.az_count
  tag                  = var.tag
  cluster_name         = var.cluster_name
}

module "eks" {
  source               =  "./eks/control_plane"
  cluster_version      = var.cluster_version
  cluster_name         = var.cluster_name
  cluster_role_name    = var.cluster_role_name
  private_subnet_ids   = module.vpc.private_subnet_ids
  depends_on           = [ module.vpc ]
}

module "worker_node" {
  source                    =  "./eks/worker_node"
  node_group_name           =  var.node_group_name
  private_subnet_ids        =  module.vpc.private_subnet_ids
  desired_size              =  var.desired_size
  kubernetes_version        =  var.cluster_version
  max_size                  =  var.max_size
  max_unavailable           =  var.max_unavailable
  min_size                  =  var.min_size
  cluster_name              =  var.cluster_name
  capacity_type             =  var.capacity_type
  instance_types            =  var.instance_types
  worker_node_iam_role_name =  var.worker_node_iam_role_name
  depends_on                = [ module.eks]
}

module "eks_addons" {
  source        = "./eks/eks_addons"
  for_each      = { for idx, addon in var.addons : idx => addon }    
  cluster_name  = module.eks.cluster_name
  addon_name    = each.value.addon_name
  addon_version = each.value.addon_version
  depends_on    = [ module.worker_node ]
}


module "argocd" {
  source        = "./argocd"
  chart_version = var.chart_version
  custom_values = var.custom_values
  depends_on    = [ module.worker_node ]  
}

module "database" {
  source              = "./eks/database"
  db_name             = var.db_name
  db_username         = var.db_username
  db_password         = var.db_password
  subnet_ids          = module.vpc.private_subnet_ids
  allowed_cidr_blocks = var.allowed_cidr_blocks
}


resource "aws_dynamodb_table" "terraform_lock" {
  name         = var.dynamodb_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.terraform_lock.name
}
