output "jenkins_url" {
  value = "http://localhost:${var.jenkins_port}"
}

output "registry_url" {
  value = "localhost:${var.registry_port}"
}
