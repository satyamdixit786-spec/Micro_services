terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "5.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "Satyam"
    container_name = "netflix-container"
    storage_account_name = "satyam123"
    key = "satya.tfstate"
    
  }
}
provider "azurerm" {
    features {
      
    }
  
}