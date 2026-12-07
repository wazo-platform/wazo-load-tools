variable "name" {
  description = "Name of the monitor instance"
  type        = string
  default     = "monitor"
}

variable "iam_instance_profile_name" {
  description = "Existing instance profile bound to the instance. Its role must allow ec2:DescribeInstances and ec2:DescribeAvailabilityZones for prometheus EC2 discovery."
  type        = string
}

variable "region" {
  description = "AWS region."
}

variable "default_tags" {
  description = "AWS default tags"
  default     = {}
}

variable "ami_name_filter" {
  description = "Filter to apply on names to retrieve AMI"
  type        = string
  default     = "debian-12-amd64-*"
}

variable "instance_type" {
  description = "AWS instance type."
}

variable "instance_user" {
  description = "Default instance user"
}

variable "subnet_id" {
  description = "AWS subnet ID."
}

variable "keypair_name" {
  description = "Key Pair name"
  type        = string
  default     = "monitor"
}

variable "public_key_path" {
  description = "Path to ssh public key file to use to deploy instances."
  type        = string
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of VPC security group IDs."
  default     = []
}

variable "root_volume_size" {
  description = "Root EBS volume size: system, swap, docker images and container logs"
  type        = number
  default     = 8
}

variable "prometheus_volume_size" {
  description = "EBS volume size to use for prometheus data"
  type        = number
  default     = 20
}

variable "pyroscope_volume_size" {
  description = "EBS volume size to use for pyroscope data"
  type        = number
  default     = 20
}

variable "cloud_config_files" {
  type        = list(string)
  description = "cloud-config files to append to monitor instance cloud-config."
  default     = []
}

variable "instance_tags" {
  type        = map(string)
  description = "Tags to set on the monitor instance only, in addition to default_tags."
  default     = {}
}
