terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "devops_net" {
  name = var.docker_network_name
}

resource "docker_volume" "jenkins_data" {
  name = "jenkins_home_data"
}

resource "docker_container" "local_registry" {
  name    = "local-registry"
  image   = "registry:2"
  restart = "always"
  ports {
    internal = 5000
    external = var.registry_port
  }
  networks_advanced {
    name = docker_network.devops_net.name
  }
}

resource "docker_container" "jenkins" {
  name    = "jenkins-local"
  image   = "jenkins/jenkins:lts-jdk17"
  restart = "always"
  ports {
    internal = 8080
    external = var.jenkins_port
  }
  ports {
    internal = 50000
    external = 50000
  }
  volumes {
    volume_name    = docker_volume.jenkins_data.name
    container_path = "/var/jenkins_home"
  }
  networks_advanced {
    name = docker_network.devops_net.name
  }
}
