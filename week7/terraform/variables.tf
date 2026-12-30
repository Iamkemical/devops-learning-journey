variable "region" {
  description = "AWS region for every resource"
  type        = string
  default     = "eu-west-1"
}

variable "owner" {
  description = "Your short name, used in names and tags"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,14}$", var.owner))
    error_message = "Use 2 to 15 lowercase letters, digits, or hyphens, starting with a letter."
  }
}

variable "my_ip" {
  description = "Your public IP address, allowed to use SSH"
  type        = string

  validation {
    condition     = can(cidrhost("${var.my_ip}/32", 0))
    error_message = "Give one IPv4 address without a /32, for example 203.0.113.10."
  }
}

variable "vpc_cidr" {
  description = "Address range of the VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "instance_type" {
  description = "EC2 size"
  type        = string
  default     = "t3.micro"
}

variable "public_key_path" {
  description = "SSH public key installed on the server"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "app_version" {
  description = "Image tag to run"
  type        = string
  default     = "v1"
}

variable "cpu_architecture" {
  description = "Processor your image was built for: X86_64, or ARM64 on Apple Silicon"
  type        = string
  default     = "X86_64"

  validation {
    condition     = contains(["X86_64", "ARM64"], var.cpu_architecture)
    error_message = "Use X86_64 or ARM64."
  }
}
