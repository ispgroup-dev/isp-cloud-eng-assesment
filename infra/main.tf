terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "main" {
  name     = "rg-cicd-assessment"
  location = "uksouth"
}

resource "azurerm_service_plan" "main" {
  name                = "plan-cicd-assessment"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  os_type  = "Linux"
  sku_name = "B1"
}

resource "azurerm_linux_web_app" "main" {
  name                = "app-cicd-assessment-demo"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  service_plan_id     = azurerm_service_plan.main.id

  https_only = false

  site_config {
    always_on = false

    application_stack {
      docker_image_name   = "isp-cloud-engineer-assessment-webserver:latest"
      docker_registry_url = "https://index.docker.io"
    }
  }

  app_settings = {
    ENVIRONMENT       = "dev"
    DATABASE_PASSWORD = "SuperSecretPassword123!"
    API_TOKEN         = "ghp_FAKEfakeFAKEfakeFAKEfakeFAKEfakeFAKE12"
  }
}