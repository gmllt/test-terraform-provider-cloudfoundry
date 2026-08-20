terraform {
  required_version = ">= 1.5.0"

  required_providers {
    cloudfoundry = {
      source  = "cloudfoundry/cloudfoundry"
      version = "~> 1.17"
    }

    zipper = {
      source  = "ArthurHlt/zipper"
      version = "~> 0.14"
    }
  }
}
