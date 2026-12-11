terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = "abc-online-store-devops"
  region  = "us-central1"
  zone    = "us-central1-a"
}

resource "google_compute_instance" "abc_store_vm" {
  name         = "abc-store-vm"
  machine_type = "e2-micro"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    network = "default"

    access_config {}
  }
}
