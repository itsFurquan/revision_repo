variable "vnet_name"{}
variable "vnet_location"{}
variable "rg_name"{}
variable "add_space"{
    type = list(string)
}
variable "subnet_add_prefixes" {}
variable "subnet_name"{}