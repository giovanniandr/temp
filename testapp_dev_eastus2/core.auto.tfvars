global = {
  location = "eastus2"
  tags = {
    environment = "dev"
  }
}

resource_groups = {
  main = {
    name     = "rg-testapp-dev-eastus2"
    location = "eastus2"
    tags = {
      environment = "dev"
    }
  }
}
