addons = [{
  addon_name    = "eks-pod-identity-agent"
  addon_version = "v1.3.2-eksbuild.2"
  },

  {
    addon_name    = "aws-ebs-csi-driver"
    addon_version = "v1.36.0-eksbuild.1"
  }
]
cidr_block                 = "10.0.0.0/16"
instance_tenancy           = "default"
enable_dns_hostnames       = "true"
tag                        = "testing"
region                     = "us-east-1"
cluster_name               = "java-react-app-cluster"
cluster_role_name          = "java-react-app-cluster-IAM-role"
az_count                   = 2
node_group_name            = "java-react-app-worker-nodes"
instance_types             = ["t3.medium"]
capacity_type              = "ON_DEMAND"
desired_size               = 3
max_size                   = 4
max_unavailable            = 1
min_size                   = 1
worker_node_iam_role_name  = "worker-node-IAM-role"
chart_version              = "7.7.1"
custom_values              = "argocd_values.yaml"
cluster_version            = "1.31"
s3_bucket_name             = "myuser1-terraform-bucket"       
dynamodb_table_name        = "terraform-lock"
s3_bucket_key              = "terraform/state"   
s3_bucket_encrypt          = true
db_name                    = "springbootdb"
db_username                = "dbadmin"
db_password                = "Password1!"
allowed_cidr_blocks        = ["10.0.0.0/16"]
account_ids                = ["026956291686"]


