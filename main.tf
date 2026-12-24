terraform {
  required_version = ">= 1.6"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name         = "nginx:1.28-alpine"
  keep_locally = true
}

resource "docker_image" "couchdb" {
  name         = "couchdb:3.3"
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = "${var.name_prefix}-nginx"
  image = docker_image.nginx.image_id
  ports {
    internal = 80
    external = var.web_port
  }
}

resource "docker_container" "couchdb" {
  name  = "${var.name_prefix}-couchdb"
  image = docker_image.couchdb.image_id
  env   = ["COUCHDB_USER=ct1_admin", "COUCHDB_PASSWORD=${var.couchdb_password}"]
  ports {
    internal = 5984
    external = var.couchdb_port
  }
}
