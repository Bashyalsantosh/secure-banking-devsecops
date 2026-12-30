variable "aws_region" {
  type = string
  default = "ap-south-1"
}
variable "project_name" {
  type = string
  default = "banking-cloud-foundation"
}
variable "environment" {
  type = string
  default = "dev"
}
variable "vpc_cidr" {
  type = string
  default = "10.40.0.0/16"
}
variable "availability_zones" {
  type = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}
variable "kubernetes_version" {
  type = string
  default = "1.30"
}
variable "node_instance_types" {
  type = list(string)
  default = ["t3.medium"]
}
variable "node_desired_size" {
  type = number
  default = 2
}
variable "node_min_size" {
  type = number
  default = 2
}
variable "node_max_size" {
  type = number
  default = 4
}