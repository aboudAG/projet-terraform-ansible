terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "docker" {}

resource "docker_image" "base" {
  name         = "debian:12-slim"
  keep_locally = true
}

resource "docker_container" "web" {
  name    = var.container_name
  image   = docker_image.base.image_id
  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = var.port
  }
}

resource "local_file" "inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content  = <<-EOT
    [web]
    ${docker_container.web.name} ansible_connection=community.docker.docker ansible_python_interpreter=/usr/bin/python3
  EOT
}
