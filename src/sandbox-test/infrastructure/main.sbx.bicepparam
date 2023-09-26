using 'main.bicep'

param env = 'sbx'
param integrationSuffix = 'int01'
param functionAppSettings = [
  {
    name: 'APP_ENVIRONMENT_NAME'
    value: 'ase-syd-ip-sbx-01.appserviceenvironment.net'
  }
  {
    name: 'APIM_GATEWAY_NAME'
    value: 'apim-syd-ip-sbx-01.azure-api.net'
  }
  {
    name: 'SERVICE_BUS_NAMESPACE_NAME'
    value: 'sb-syd-ip-sbx-02'
  }
  {
    name: 'STORAGE_ACCOUNT_DATA_NAME'
    value: 'stasydipsbxdat02'
  }
  {
    name: 'STORAGE_ACCOUNT_TEL_NAME'
    value: 'stasydipsbxtel02'
  }
  {
    name: 'KEY_VAULT_SHARED_NAME'
    value: 'akv-syd-ip-sbx-02'
  }
  {
    name: 'KEY_VAULT_APIM_NAME'
    value: 'akv-syd-ip-sbx-03'
  }
]

param logicAppSettings = [
  {
    name: 'TestLogicAppSetting01'
    value: 'LogicSettingValue01'
  }
  {
    name: 'TestLogicAppSetting02'
    value: 'LogicSettingValue02'
  }
]
