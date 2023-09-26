using 'main.bicep'

param env = 'sbx'
param functionAppSettings = [
  {
    name: 'ServiceBusConnectionString'
    value: '@Microsoft.KeyVault(VaultName=akv-syd-ip-sbx-01;SecretName=ServiceBusWriteConnectionString)'
  }
]
