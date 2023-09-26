using 'main.bicep'

param env = 'prd'
param logicAppSettings = [
  {
    name: 'ServiceBusConnectionString'
    value: '@Microsoft.KeyVault(VaultName=akv-syd-ip-sbx-01;SecretName=ServiceBusWriteConnectionString)'
  }
]
