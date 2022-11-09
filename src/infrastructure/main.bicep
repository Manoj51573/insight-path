param env string
param logicAppSettings array
var intid = 'INTEGRATION RG SUFFIX - REPLACE'

// Service Bus Topic Variables
//
// var sharedResourceGroupName = 'arg-syd-ais-${env}-shared'
// var topicName = 'SET TOPIC NAME'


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

// Subscribing to a Service Bus Topic. Remove if not required
//
module serviceBusTopicSubscriptionDeployment1 'br/MicrosoftModules:microsoft.servicebus/namespaces/topics/subscriptions:0.4' = {
  name: 'sbTopicSub-${topicName}-${intid}'
  params: {
    serviceBusName: landingZone.serviceBusName
    topicName: '${topicName}'
    subscriptionName: intid
  }
  scope: resourceGroup(sharedResourceGroupName)
}
