resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_virtual_network" "vnet" {
  name = "${var.project_name}-vnet"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space = ["10.20.0.0/16"]
}
resource "azurerm_subnet" "subnet" {
  name = "vm-subnet"
  resource_group_name = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = ["10.20.1.0/24"]
}
resource "azurerm_network_security_group" "nsg" {
  name = "${var.project_name}-nsg"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  security_rule {
    name = "SSH-From-Internet-Restrict-After-Deploy"
  priority = 110
  direction = "Inbound"
    access = "Allow"
  protocol = "Tcp"
  source_port_range = "*"
  destination_port_range = "22"
    source_address_prefix = "YOUR_PUBLIC_IP/32"
  destination_address_prefix = "*"
  }
}
resource "azurerm_subnet_network_security_group_association" "assoc" {
  subnet_id = azurerm_subnet.subnet.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}
resource "azurerm_public_ip" "pip" {
  name = "${var.project_name}-pip"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method = "Static"
  sku = "Standard"
}
resource "azurerm_network_interface" "nic" {
  name = "${var.project_name}-nic"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  ip_configuration {
    name = "primary"
  subnet_id = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
  public_ip_address_id = azurerm_public_ip.pip.id
  }
}
resource "azurerm_linux_virtual_machine" "vm" {
  name = "${var.project_name}-linux01"
  resource_group_name = azurerm_resource_group.rg.name
  location = var.location
  size = var.vm_size
  admin_username = var.admin_username
  network_interface_ids = [azurerm_network_interface.nic.id]
  disable_password_authentication = true
  admin_ssh_key { username = var.admin_username
  public_key = var.ssh_public_key }
  os_disk { caching = "ReadWrite"
  storage_account_type = "Standard_LRS" }
  source_image_reference {
    publisher = "Canonical"
  offer = "0001-com-ubuntu-server-jammy"
  sku = "22_04-lts-gen2"
  version = "latest"
  }
}
