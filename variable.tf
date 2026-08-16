//here we provide key pair

variable "key_name" {
  default     = "ec2"
  type        = string
  description = "ec2 instance key name"

}

variable "ubuntu_version" {
  default     = "26.04"
  type        = string
  description = "latest version"
}

variable "ssh_port" {
  default     = 22
  description = "open port"
  type        = string

}

variable "cidr_block" {
  default     = "0.0.0.0/0"
  type        = string
  description = "ssh open cidr blokv"


}