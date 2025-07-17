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

// @description('Array of public certificates to be used in the Function App. Example = [{ name: \'cert1\' value: \'cert1Value\'}]')
// param publicCerts array = []

// Integration Landing Zone Configuration
// module configuration 'br/IntegrationModules:landing-zone:v3.0.1' = {
//   name: 'configuration'
//   params: {
//     environment: env
//   }
// }

// var landingZone = configuration.outputs.landingZone

// // Integration Pattern
// module mainDeployment 'br/IntegrationModules:pattern:v3.0.1' = {
//   name: 'integrationDeployment-${integrationSuffix}'
//   params: {
//     integrationSuffix: integrationSuffix
//     landingZone: landingZone
//     platform: configuration.outputs.platform
//     env: env
//     functionApp: {
//       name: 'func-ae-ais-${env}-${integrationSuffix}'
//       appServicePlan: landingZone.appServiceName
//       appSettings: functionAppSettings
//       //publicCerts: publicCerts
//       workerRuntime: 'dotnet-isolated'
//       workerVersion: 'v8.0'
//     }
//   }
// }




@description('Name of the Function App')
param functionAppName string = 'my-func-app'
@description('Location for all resources')
param location string = resourceGroup().location
// 🔹 1. Storage Account (required for Function App)
module storage 'br/public:avm/res/storage/storageaccount:0.4.2' = {
 name: 'storageAccount'
 params: {
   name: uniqueString(resourceGroup().id, functionAppName)
   location: location
   sku: {
     name: 'Standard_LRS'
   }
   kind: 'StorageV2'
 }
}
// 🔹 2. App Service Plan (Y1 = Consumption Plan)
module appServicePlan 'br/public:avm/res/web/serverfarm:0.4.1' = {
 name: 'functionPlan'
 params: {
   name: '${functionAppName}-plan'
   location: location
   sku: {
     name: 'Y1'
     capicity: 0
   }
 }
}
// 🔹 3. Function App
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
     linuxFxVersion: 'DOTNET|8.0'
   }
 }
}







// // Create Storage Account
// module storage 'br:ghcr.io/azure/bicep/modules/storage/account:1.0.3' = {
//  name: 'storageAccount'
//  params: {
//    name: 'funcstor${uniqueString(resourceGroup().id)}'
//    location: resourceGroup().location
//    sku: 'Standard_LRS'
//    kind: 'StorageV2'
//  }
// }
// // Create App Service Plan
// module serverfarm 'br/public:avm/res/web/serverfarm:<0.4.1>' = {
//  name: 'functionPlan'
//  params: {
//    name: 'func-app-plan'
//    location: resourceGroup().location
//    sku: {
//      name: 'Y1'  // Y1 = Consumption plan for Function Apps
//      tier: 'Dynamic'
//    }
//  }
// }
// // Deploy Function App
// module functionApp 'br:ghcr.io/azure/bicep/modules/appservice/functionapp:1.0.2' = {
//  name: 'functionAppDeploy'
//  params: {
//    name: 'myfuncapp${uniqueString(resourceGroup().id)}'
//    location: resourceGroup().location
//    serverFarmId: appServicePlan.outputs.resourceId
//    storageAccountName: storage.outputs.name
//    siteConfig: {
//      linuxFxVersion: 'DOTNET|8.0'
//    }
//    //appSettings: functionAppSettings
//    httpsOnly: true
//  }
// }


