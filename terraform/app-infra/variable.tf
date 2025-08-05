variable "env" {
  description = "This is the programming environment"
  type        = string
}

variable "bucket_name" {
  description = "Name of the AWS S3 bucket"
  type        = string
}

variable "instance_count" {
  description = "Number of instances to be created"
  type        = number
}

variable "instance_ami_id" {
  description = "AMI ID of the instance (Amazon Machine Image)"
  type        = string
  default     = "ami-0f918f7e67a3323f0"
}

variable "instance_type" {
  description = "Type of instances to run"
  type        = string
}

variable "instance_volume_size" {
  description = "Root storage size"
  type        = number
}
