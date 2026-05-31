variable "aws_region"          { type = string; default = "eu-west-1" }
variable "cluster_name"        { type = string; default = "gitops-platform" }
variable "environment"         { type = string; default = "dev" }
variable "kubernetes_version"  { type = string; default = "1.30" }
variable "node_instance_type"  { type = string; default = "t3.medium" }
