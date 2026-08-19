resource "azurerm_resource_group" "rg3" {
  name     = "kaky"
  location = "central india"
}

resource "azurerm_storage_account" "rg2" {
  name                     = "stgnikita"
  resource_group_name      = azurerm_resource_group.rg3.name
  location                 = azurerm_resource_group.rg3.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "staging"
  }
}


resource "azurerm_storage_container" "cont" {
  name                  = "september"
  storage_account_id    = azurerm_storage_account.rg2.id
  container_access_type = "private"
}