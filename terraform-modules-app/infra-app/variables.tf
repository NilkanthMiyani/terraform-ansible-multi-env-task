variable "env" {
    description = "The environment for my infrastructure"
    type        = string
}

variable "bucket_name" {
    description = "This is the bucket name for my infrastructure"
    type        = string
}

variable "instance_count" {
    description = "This is the number of ec2-instance"
  
}

variable "instance_type" {
    description = "This is the instance type for my infrastructure"
    type        = string
}

variable "ec2_ami_id" {
    description = "This is the AMI ID for my EC2 instance"
    type        = string
}

variable "hash_key" {
    description = "This is the hash key for my dynamodb table"
    type        = string
}