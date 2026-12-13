variable "name" {
  default = "postgres"
  description = "db cluster name"
}

variable "env" {
  description = "The environment name"
  type        = string
}
