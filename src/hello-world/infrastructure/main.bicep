@description('Shortcode of the environment being delpoyed to.')
@minLength(3)
@maxLength(3)
param env string

@description('Suffix to be added to the integration name. Should be short. Example = "int01"')
@minLength(3)
@maxLength(10)
param integrationSuffix string

@description('Array of settings for Function App. Example = [{ name: \'WEBSITE_RUN_FROM_PACKAGE\' value: \'1\'}]')
param functionAppSettings array = []



param location string = resourceGroup().location
param functionAppName string = 'my-avm-func'
// Storage Account
module storage 'br/public:avm/res/storage/storageaccount:0.4.2' = {
 name: 'storage'
 params: {
   name: toLower(uniqueString(resourceGroup().id, functionAppName))
   location: location
   sku: {
     name: 'Standard_LRS'
   }
   kind: 'StorageV2'
 }
}
// App Service Plan (Consumption Y1)
module appServicePlan 'br/public:avm/res/web/serverfarm:0.4.1' = {
 name: 'functionPlan'
 params: {
   name: '${functionAppName}-plan'
   location: location
   skuName: 'Y1'
   skuCapacity: 0
 }
}
// Function App
module functionApp 'br/public:avm/res/web/sites/functionapp:0.4.2' = {
 name: 'functionApp'
 params: {
   name: functionAppName
   location: location
   serverFarmId: appServicePlan.outputs.resourceId
   storageAccountName: storage.outputs.name
   storageAccountResourceGroup: resourceGroup().name
   kind: 'functionapp'
   siteConfig: {
     runtimeStack: 'dotnet'
     runtimeVersion: '6'
     ftpsState: 'Disabled'
   }
 }
}


