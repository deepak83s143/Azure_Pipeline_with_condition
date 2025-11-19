rg_create = {
  rg1 = {
    name     = "deepak-rg"
    location = "centralindia"
  }
  rg2 = {
    name       = "deepak1-rg"
    location   = "eastus"
    managed_by = "Manya"
    tags = {
      "environment" = "dev"
    }
  }
  rg3 = {
     name = "test1-mdm"
     location = "centralindia"
  }
}

stg-create = {
  stg1 = {
    name                     = "depakstg"
    resource_group_name      = "deepak-rg"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"

  }
}

vnet_create = {
  "vnet1" = {
    name = "vnet1"
    resource_group_name = "deepak-rg"
    location = "centralindia"
    address_space = ["192.168.0.0/16"]
    subnet = [
        {
        name = "subnet1"
        address_prefixes = ["192.168.1.0/24"]
        }
    ]
  }
  "vnet2" = {
    name = "vnet2"
    resource_group_name = "deepak1-rg"
    location = "centralindia"
    address_space = ["172.168.0.0/16"]
    subnet = [
        {
        name = "subnet2"
        address_prefixes = ["172.168.1.0/24"]
        }
    ]
  }
  "vnet3" = {
    name = "vnet3"
    resource_group_name = "deepak-rg"
    location = "centralindia"
    address_space = ["172.167.0.0/16"]
    subnet = [
        {
        name = "subnet3"
        address_prefixes = ["172.167.1.0/24"]
        },
        {
        name = "subnet4"
        address_prefixes = ["172.167.2.0/24"]
        }
    ]

  }
}

pip_mdm = {
  "pip1" = {
    pip_name = "mdm-pip1"
    resource_group_name = "deepak-rg"
    location = "centralindia"
    allocation_method = "Static"
  }
}

net_interface = {
  "net_interface1" = {
    name = "net_interface1"
    resource_group_name = "deepak-rg"
    location = "centralindia"
    ip_config_name = "ip-con-1"
    private_ip_address_allocation = "Dynamic"
    vnet_key = "vnet1"
    subnet_index = 0

  }
}

vnet_subnet_ids = {
  "subnet1" = [ "subnet1" ]
}

vm_create = {
  "vm1" = {
      name = "mdm-vm1"
      resource_group_name = "deepak-rg"
      location = "centralindia"
      size = "Standard_D2a_v4"
      storage_account_type = "Standard_LRS"
      caching = "ReadWrite"
      disable_password_authentication = false
      publisher = "canonical"
      offer = "0001-com-ubuntu-server-jammy"
      sku = "22_04-lts"
      version = "latest"
  }
}
