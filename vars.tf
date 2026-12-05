variable "AWS_ACCESS_KEY" {
  type      = string
  default   = null
  sensitive = true
}

variable "AWS_SECRET_KEY" {
  type      = string
  default   = null
  sensitive = true
}

variable "AWS_SESSION_TOKEN" {
  type      = string
  default   = null
  sensitive = true
}

variable "AWS_REGION" {
  description = "AWS region where the infrastructure will be created"
  type        = string
  default     = "eu-north-1"
}

variable "AMIS" {
  type = map(string)
  default = {
    eu-north-1 = "ami-083dedce92603a2ad"
    us-east-1  = "ami-0d6dd9e8265d48906"
    us-west-2  = "ami-0f94ecc636ab88a17"
    eu-west-1  = "ami-06d02322fd0dc8fb2"
  }
}

variable "allowed_ingress_cidrs" {
  description = "IP addresses allowed to access the EC2 instance"
  type        = list(string)

}

