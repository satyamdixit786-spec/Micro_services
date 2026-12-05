resource_group ={
    rg1= {
        name = "netflix"
        location = "eastus"
    }
}

virtual_network = {
    vnet1 = {
    name = "netflix-vnet"
    location = "eastus"
    resource_group_name = "netflix"
    address_space = ["10.0.0.0/24"]
    }
}

subnet = {
    sub1= {
    name = "netflix-subnet"
    virtual_network_name = "netflix-vnet"
    address_prefixes = ["10.0.0.0/26"]
    resource_group_name = "netflix"
    }
}

pip = {
    pip1={
    name = "netflix-pip"
    location = "eastus"
    allocation_method = "Static"
    resource_group_name = "netflix"

    }
}

vm = {
    vm1={
 name                = "netflix-vm"
  resource_group_name = "netflix"
  location            = "eastus"
  size                = "Standard_B2s"
  admin_username      = "satyam-netflix"
  admin_password      = "Netflix@45"
  pip_name            = "netflix-pip"
  virtual_network_name = "netflix-vnet"
  subnet_name          = "netflix-subnet"
  nic_name             = "netflix-nic"
  




    }
}