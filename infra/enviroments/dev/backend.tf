terraform {
    backend "azurerm"{
        resource_group_name = "rg-rfstate"
        storage_account_name = "sttfstateportfolio"
        container_name = "tfstate"
        key = "dev.terraform.tfstate"
    }
}