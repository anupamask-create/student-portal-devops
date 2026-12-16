
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///Users/anupamaskumar/.docker/run/docker.sock"
}

# Build the Docker image
resource "docker_image" "student_portal" {
  name = "student-portal:1.0"

  build {
    context = "."
  }
}

# Create and run the container
resource "docker_container" "student_portal" {
  name  = "student-portal-terraform"
  image = docker_image.student_portal.image_id

  ports {
    internal = 80
    external = 8081
  }
}
