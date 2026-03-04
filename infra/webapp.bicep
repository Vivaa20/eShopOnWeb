param webAppName string
param sku string = 'S1'
param location string = resourceGroup().location

// Must be one of the allowed names from the policy error
param appServicePlanName string = 'az400m03l08-sp1'

resource appServicePlan 'Microsoft.Web/serverfarms@2022-09-01' = {
  name: toLower(appServicePlanName)
  location: location
  properties: {
    reserved: true
  }
  sku: {
    name: sku
  }
}

resource appService 'Microsoft.Web/sites@2022-09-01' = {
  name: webAppName
  kind: 'app'
  location: location
  properties: {
    serverFarmId: appServicePlan.id
    siteConfig: {
      linuxFxVersion: 'DOTNETCORE|8.0'
      appSettings: [
        {
          name: 'ASPNETCORE_ENVIRONMENT'
          value: 'Development'
        }
        {
          name: 'UseOnlyInMemoryDatabase'
          value: 'true'
        }
      ]
    }
  }
}
