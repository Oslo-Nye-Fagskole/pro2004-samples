targetScope = 'subscription'

param location string = 'westeurope'

resource shop 'Microsoft.Resources/resourceGroups@2022-09-01' = {
  name: 'rg-pro2004-iac'
  location: location
  tags: {
    environment: 'development'
  }
}

output resourceGroupId string = shop.id
