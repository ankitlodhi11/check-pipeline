data_dog = {
  rg1 = {
    name     = "uat-rg"
    location = "Central India"
  }
}

data_link = {
  st1 = {
    name                     = "uatstcentral001"
    resource_group_name      = "uat-rg"
    location                 = "Central India"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

data_vnets = {
  vnet1 = {
    name                = "uat-vnet"
    resource_group_name = "uat-rg"
    location            = "Central India"
    address_space       = ["10.30.0.0/16"]
  }
}

data_pips = {
  pip1 = {
    name                = "uat-pip"
    resource_group_name = "uat-rg"
    location            = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
  }
}

data_subnets = {
  subnet1 = {
    name                 = "uat-subnet"
    resource_group_name  = "uat-rg"
    virtual_network_name = "uat-vnet"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

data_nics = {
  nic1 = {
    name                 = "uat-nic"
    location             = "Central India"
    resource_group_name  = "uat-rg"
    subnet_name          = "uat-subnet"
    virtual_network_name = "uat-vnet"
    public_ip_name       = "uat-pip"
    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }
  }
}

data_nsgs = {
  nsg1 = {
    name                = "uat-nsg"
    location            = "Central India"
    resource_group_name = "uat-rg"
    nic_name            = "uat-nic"
    security_rules = [
      {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

data_kvs = {
  kv1 = {
    name                = "uat-kv-ankit-001"
    location            = "Central India"
    resource_group_name = "uat-rg"
    sku_name            = "standard"
    secret_name         = "uat-vm-admin-password"
  }
}

data_vms = {
  vm1 = {
    name                          = "uat-linux-vm"
    resource_group_name           = "uat-rg"
    location                      = "Central India"
    size                          = "Standard_B2ats_v2"
    nic_name                      = "uat-nic"
    admin_username                = "azureuser"
    key_vault_name                = "uat-kv-ankit-001"
    key_vault_resource_group_name = "uat-rg"
    secret_name                   = "uat-vm-admin-password"
    install_nginx                 = true
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
  }
}
