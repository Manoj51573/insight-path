using 'main.bicep'

param env = 'sbx'
param logicAppSettings = [
  {
    name: 'ServiceBusConnectionString'
    value: '@Microsoft.KeyVault(VaultName=akv-syd-ip-sbx-01;SecretName=ServiceBusWriteConnectionString)'
  }
  {
    name: 'ServiceBusQueueName'
    value: 'bq-samplequeue-dev-id01'
  }
  {
    name: 'ApplicationDbConnectionString'
    value: '@Microsoft.KeyVault(VaultName=akv-syd-ip-sbx-01;SecretName=ApplicationDbConnectionString)'
  }
]
