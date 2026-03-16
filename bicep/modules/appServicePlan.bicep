param location string
param appServicePlanName string
param environment string = 'dev'
param skuName string = 'S1'
param skuCapacity int = 1

resource appServicePlan 'Microsoft.Web/serverfarms@2022-09-01' = {
  name: appServicePlanName
  location: location
  kind: 'Windows'
  properties: {
    reserved: false
  }
  sku: {
    name: skuName
    capacity: skuCapacity
  }
  tags: {
    environment: environment
  }
}

output appServicePlanId string = appServicePlan.id
output appServicePlanName string = appServicePlan.name
