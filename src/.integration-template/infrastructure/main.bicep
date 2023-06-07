param env string
param logicAppSettings array = []
var intid = '<integration suffix>'

// Integration Landing Zone Configuration
module configuration 'br/IntegrationModules:landing-zone:v1' = {
  name: 'configuration'
  params: {
    environment: env
  }
}

var landingZone = configuration.outputs.landingZone

// Integration Pattern
module mainDeployment 'br/IntegrationModules:pattern:v1' = {
  name: 'integrationDeployment-${intid}'
  params: {
    integrationSuffix: intid
    landingZone: landingZone
    platform: configuration.outputs.platform
    env: env
    logicApp: {
      name: 'lap-syd-ais-${env}-${intid}'
      appServicePlan: landingZone.appServiceName
      appSettings: logicAppSettings
    }
  }
}
