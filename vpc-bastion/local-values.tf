locals {
  owner = "ntserashchuk"
  common_tags = {
    owner       = local.owner
    environment = "dev"
  }
}