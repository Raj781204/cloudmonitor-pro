variable aws_region {
  type        = string
  description = "region"
  default     = "us-west-2"
}

variable "access_key" {
  description = "AWS access key"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "AWS secret key"
  type        = string
  sensitive   = true
}

#CIDR
variable cidr_vpc {
  type        = string
  description = "cidr"
  default     = "10.0.0.0/16"   #65536
}

#pubsub-1
variable subpub1 {
  type        = string
  description = "subnet"
  default     = "10.0.1.0/28"   #256
}

#az-pub-1
variable az_sub_pub1 {
  type        = string
  description = "az-zone"
  default     = "us-west-2a" 
}

#AMI
variable ami_id {
  type        = string
  description = "ami-id"
  default     = "ami-03aa99ddf5498ceb9" 
}

#Instance Type
variable instance_type {
  type        = string
  description = "instance-type"
  default     = "t2.medium" 
}
