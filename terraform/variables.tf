variable "docker_network_name" {
  type    = string
  default = "devops_local_net"
}

variable "registry_port" {
  type    = number
  default = 5001
}

variable "jenkins_port" {
  type    = number
  default = 8080
}
