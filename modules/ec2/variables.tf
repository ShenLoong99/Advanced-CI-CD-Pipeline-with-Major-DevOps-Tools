variable "sg_id" {
  description = "ID of the Security Group"
  type        = string
}

variable "public_subnet_id" {
  description = "ID of the public subnet"
  type        = string
}

variable "instance_names" {
  description = "List of EC2 instance names to create"
  type        = list(string)
}
