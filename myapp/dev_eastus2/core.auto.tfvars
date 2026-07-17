global = {
  location = "eastus2"
  tags = {
    environment = "dev"
  }
}

resource_groups = {
  main = {
    name     = "rg-myapp-dev-eastus2"
    location = "eastus2"
    tags = {
      environment = "dev"
    }
  }
}
