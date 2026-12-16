targetScope = 'subscription'

module shop '../modules/resource-group.bicep' = {
  name: 'shop-group'
  params: {
    name: 'rg-pro2004-iac'
    location: 'westeurope'
  }
}

output shopGroupId string = shop.outputs.resourceGroupId
