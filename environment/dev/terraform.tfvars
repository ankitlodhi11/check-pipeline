data_dog = {
  rg1 = {
    name     = "dev-rg"
    location = "Central India"
  }

  rg2 = {
    name     = "dev-east-rg"
    location = "East US"
  }
}

data_link = {
  st1 = {
    name                     = "devstcentral001"
    resource_group_name      = "dev-rg"
    location                 = "Central India"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }

  st2 = {
    name                     = "devsteast001"
    resource_group_name      = "dev-east-rg"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "ZRS"
  }
}

data_vnets = {
  datavnet = {
    name                = "dev-vnet"
    resource_group_name = "dev-rg"
    location            = "Central India"
    address_space       = ["10.10.0.0/16"]
  }

  backentend = {
    name                = "dev-east-vnet"
    resource_group_name = "dev-east-rg"
    location            = "East US"
    address_space       = ["10.20.0.0/16"]
  }
}

data_pips = {
  pip1 = {
    name                = "dev-pip"
    resource_group_name = "dev-rg"
    location            = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
  }

  appgw_pip = {
    name                = "dev-appgw-pip"
    resource_group_name = "dev-rg"
    location            = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
  }
}

data_subnets = {
  subnet1 = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.10.1.0/24"]
  }

  appgw_subnet = {
    name                 = "dev-appgw-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.10.2.0/24"]
  }

  pe_subnet = {
    name                              = "dev-pe-subnet"
    resource_group_name               = "dev-rg"
    virtual_network_name              = "dev-vnet"
    address_prefixes                  = ["10.10.3.0/24"]
    private_endpoint_network_policies = "Disabled"
  }

  subnet2 = {
    name                 = "dev-east-subnet"
    resource_group_name  = "dev-east-rg"
    virtual_network_name = "dev-east-vnet"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

data_nics = {
  nic1 = {
    name                 = "dev-nic"
    location             = "Central India"
    resource_group_name  = "dev-rg"
    subnet_name          = "dev-subnet"
    virtual_network_name = "dev-vnet"
    public_ip_name       = "dev-pip"
    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }
  }

  nic2 = {
    name                 = "dev-east-nic"
    location             = "East US"
    resource_group_name  = "dev-east-rg"
    subnet_name          = "dev-east-subnet"
    virtual_network_name = "dev-east-vnet"
    public_ip_name       = null
    ip_configuration = {
      name                          = "internal"
      private_ip_address_allocation = "Dynamic"
    }
  }
}

data_nsgs = {
  nsg1 = {
    name                = "dev-nsg"
    location            = "Central India"
    resource_group_name = "dev-rg"
    nic_name            = "dev-nic"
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

  nsg2 = {
    name                = "dev-east-nsg"
    location            = "East US"
    resource_group_name = "dev-east-rg"
    nic_name            = "dev-east-nic"
    security_rules = [
      {
        name                       = "Allow-SSH-From-Public-VM"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "10.10.1.0/24"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTP-From-VNet"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "10.10.0.0/16"
        destination_address_prefix = "*"
      }
    ]
  }
}

data_kvs = {
  kv1 = {
    name                = "dev-kv-ankit-001"
    location            = "Central India"
    resource_group_name = "dev-rg"
    sku_name            = "standard"
    secret_name         = "dev-vm-admin-password"
  }
}

data_vms = {
  vm1 = {
    name                          = "dev-linux-vm"
    resource_group_name           = "dev-rg"
    location                      = "Central India"
    size                          = "Standard_B2ats_v2"
    nic_name                      = "dev-nic"
    admin_username                = "azureuser"
    key_vault_name                = "dev-kv-ankit-001"
    key_vault_resource_group_name = "dev-rg"
    secret_name                   = "dev-vm-admin-password"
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

  vm2 = {
    name                          = "dev-east-linux-vm"
    resource_group_name           = "dev-east-rg"
    location                      = "East US"
    size                          = "Standard_D2nls_v6"
    nic_name                      = "dev-east-nic"
    admin_username                = "azureuser"
    key_vault_name                = "dev-kv-ankit-001"
    key_vault_resource_group_name = "dev-rg"
    secret_name                   = "dev-vm-admin-password"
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

data_peerings = {
  central_to_east = {
    source_peering_name   = "dev-vnet-to-east-vnet"
    source_vnet_name      = "dev-vnet"
    source_resource_group = "dev-rg"
    remote_peering_name   = "dev-east-vnet-to-central-vnet"
    remote_vnet_name      = "dev-east-vnet"
    remote_resource_group = "dev-east-rg"
  }
}

data_postgres = {
  pg1 = {
    name                            = "dev-psql-ankit-001"
    resource_group_name             = "dev-rg"
    location                        = "Central India"
    version                         = "16"
    sku_name                        = "B_Standard_B1ms"
    storage_mb                      = 32768
    backup_retention_days           = 7
    administrator_login             = "psqladmin"
    database_name                   = "devdb"
    key_vault_name                  = "dev-kv-ankit-001"
    key_vault_resource_group_name   = "dev-rg"
    secret_name                     = "dev-postgres-admin-password"
    private_endpoint_name           = "dev-psql-pe"
    private_service_connection_name = "dev-psql-psc"
    subnet_name                     = "dev-pe-subnet"
    virtual_network_name            = "dev-vnet"
    private_dns_zone_name           = "privatelink.postgres.database.azure.com"
    linked_vnets = [
      {
        link_name           = "dev-vnet-psql-dns-link"
        vnet_name           = "dev-vnet"
        resource_group_name = "dev-rg"
      },
      {
        link_name           = "dev-east-vnet-psql-dns-link"
        vnet_name           = "dev-east-vnet"
        resource_group_name = "dev-east-rg"
      }
    ]
  }
}

data_appgws = {
  appgw1 = {
    name                   = "dev-appgw"
    resource_group_name    = "dev-rg"
    location               = "Central India"
    sku_name               = "Standard_v2"
    sku_tier               = "Standard_v2"
    capacity               = 1
    subnet_name            = "dev-appgw-subnet"
    virtual_network_name   = "dev-vnet"
    public_ip_name         = "dev-appgw-pip"
    frontend_port          = 80
    backend_port           = 80
    protocol               = "Http"
    request_timeout        = 60
    cookie_based_affinity  = "Disabled"
    health_probe_path      = "/"
    health_probe_interval  = 30
    health_probe_timeout   = 30
    health_probe_threshold = 3
  }
}
