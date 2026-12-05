module "rg" {
    source = "../../Module/azurerm_resource_group"
     rg    = var.resource_group

  }

  module "vnet" {
    depends_on = [ module.rg ]
    source = "../../Module/azurerm_vnet"
    vnet =  var.virtual_network
    
  }

  module "subnet" {
    depends_on = [ module.vnet ]
    source = "../../Module/azurerm_subnet"
    subnet = var.subnet
    
  }

  module "pip" {
    depends_on = [ module.rg ]
    source = "../../Module/azurerm_pip"
    pip = var.pip
    
  }

  module "vm" {
    depends_on = [ module.subnet,module.pip ]
    source = "../../Module/azurerm_vm"
    vm =  var.vm
    
  }
