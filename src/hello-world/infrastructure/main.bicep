// @description('Shortcode of the environment being delpoyed to.')
// @minLength(3)
// @maxLength(3)
// param env string

// @description('Suffix to be added to the integration name. Should be short. Example = "int01"')
// @minLength(3)
// @maxLength(10)
// param integrationSuffix string

// @description('Array of settings for Function App. Example = [{ name: \'WEBSITE_RUN_FROM_PACKAGE\' value: \'1\'}]')
// param functionAppSettings array = []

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




@description('Shortcode of the environment being delpoyed to.')
@minLength(3)
@maxLength(3)
param env string

@description('Suffix to be added to the integration name. Should be short. Example = "int01"')
@minLength(3)
@maxLength(10)
param integrationSuffix string

// @description('Array of settings for Function App. Example = [{ name: \'WEBSITE_RUN_FROM_PACKAGE\' value: \'1\'}]')
// param functionAppSettings array = []



param location string = resourceGroup().location
param functionAppName string = 'fun-syd-ip-${env}-${integrationSuffix}'
// Storage Account
module storageAccount 'br/public:avm/res/storage/storage-account:0.25.0' = {
 name: 'storage'
 params: {
   name: toLower(uniqueString('${resourceGroup().id}${functionAppName}', functionAppName))
   location: location
   skuName: 'Standard_LRS'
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
module functionApp 'br/public:avm/res/web/site:0.16.1' = {
 name: 'functionApp'
 params: {
    name: functionAppName
   location: location
   serverFarmResourceId: appServicePlan.outputs.resourceId
   storageAccountRequired: true
   managedIdentities: {
      systemAssigned: true
    }
   configs: [
      {
        name: 'appsettings'
        properties: {
          FUNCTIONS_WORKER_RUNTIME: 'dotnet-isolated'         
          FUNCTIONS_EXTENSION_VERSION: '~4'
          WEBSITE_RUN_FROM_PACKAGE: '1'
          AzureWebJobsStorage: storageAccount.outputs.primaryConnectionString
          Functions_WorkerRuntime: 'dotnet-isolated'
          Functions_WorkerRuntimeVersion: '8.0'
        }
      storageAccountResourceId: storageAccount.outputs.resourceId
      //storageAccountUseIdentityAuthentication: true
      }
    ]

    
   //storageAccountName: storage.outputs.name
   //storageAccountResourceGroup: resourceGroup().name
   kind: 'functionapp'
    siteConfig: {
      alwaysOn: false
      use32BitWorkerProcess: false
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
