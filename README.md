# Introduction

The Azure Integration Pattern Template provides a repository template for developing integration patterns. Development is accelerated by providing folder structure, pipelines and references Bicep modules.

The solution relies on Bicep modules from the [Azure Integration Accelerator (github.com)](https://github.com/Insight-Services-APAC/azure-integration-accelerator). See the `.azdo` folder on how to publish the Bicep modules

## Folder Structure

Files & Folder | Description
--- | ---
`.azdo` | Defines Azure DevOps Pipelines (yaml). These definitions need to be manually imported into ADO
[.azdo/.deploy.yaml](/.azdo/.deploy.yaml) | Pipeline template. Copy for each new integration
`src` | Contains solution assets including infrastructure, functions and workflows
`src/<integration-suffix>/infrastructure` | Infrastructure as code in Bicep. Should include a `main.bicep` and parameter files
`src/<integration-suffix>/workflow` | Contains Logic App workflow definitions
`src/<integration-suffix>/function` | Contains Function App workflow definitions
[`bicepconfig.json`](bicepconfig.json) | Bicep Registry configuration. Required to retrieve modules from Azure Container Registry. Ensure you have authenticated with AZ CLI and have ACR Pull over the registry

## Infrastructure

The integration infrastructure is defined using [Bicep](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/overview?tabs=bicep).

Bicep Modules are leveraged To provide repeatable patterns and simplify integration definitions. Pattern Modules are stored in an Azure Container Registry to ensure that all workflows have access to the same Modules.

Connectivity to remote Bicep registries is configured within the [bicepconfig.json](bicepconfig.json) file. More information on Module configuration is available at [Add module settings in the Bicep config file](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/bicep-config-modules)

You will need `AcrPull` on the Azure Container Registry to locally work with the `landingZone` and `pattern` modules.

### Integration Modules

## Build and Test

Build and test is executed in Azure DevOps. See the pipeline definition [.pipeline/deploy.yaml](.pipeline/deploy.yaml)

## Contribute

Create a branch named `feature/<work item id>-<feature-description>`
