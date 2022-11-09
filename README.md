# Introduction

The Azure Integration Pattern Template provides a repository template for developing integration patterns. Development is accelerated by providing folder structure, pipelines and references Bicep modules.

The solution relies on Bicep modules from the [Azure Integration Accelerator (github.com)](https://github.com/Insight-Services-APAC/azure-integration-accelerator). See the `.pipelines` folder on how to publish the Bicep modules

## Getting Started

Before using for a client, configuration of variables that reflect the client's environment is required. Search this repo for `[REPLACE-ME]` for items to configure.

## Folder Structure

Folder | Description
--- | ---
`.pipeline` | Defines Azure DevOps Pipelines (yaml). These definitions need to be manually imported into ADO
`src` | Contains solution assets including infrastructure, functions and workflows
`src/infrastructure` | Infrastructure as code in Bicep. Should include a `main.bicep` and parameter files
`src/workflow` | Contains Logic App workflow definitions
`src/function` | Contains Function App workflow definitions
[`bicepconfig.json`](bicepconfig.json) | Bicep Registry configuration. Required to retrieve modules from Azure Container Registry. Ensure you have authenticated with AZ CLI and have ACR Pull over the registry

## Logic Apps

Logic Apps are defined within the [/src/workflow](/src/workflow) folder. One or more workflow subfolders can be created for each workflow.

Logic Apps require Function Runtime ~3 and storage emulation to execute. This configuration will conflict with Function Apps which are currently at version ~4. To provide a stable working environment, a Dev Container configuration is provided at [src/workflow/.devcontainer](src/workflow/.devcontainer).

More information on Dev Containers can be found at [Developing inside a Container](https://code.visualstudio.com/docs/devcontainers/containers).

## Infrastructure

The integration infrastructure is defined using [Bicep](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/overview?tabs=bicep).

Bicep Modules are leveraged To provide repeatable patterns and simplify integration definitions. Pattern Modules are stored in an Azure Container Registry to ensure that all workflows have access to the same Modules.

Connectivity to remote Bicep registries is configured within the [bicepconfig.json](bicepconfig.json) file. More information on Module configuration is available at [Add module settings in the Bicep config file](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/bicep-config-modules)

## Build and Test

Build and test is executed in Azure DevOps. See the pipeline definition [.pipeline/deploy.yaml](.pipeline/deploy.yaml)

## Contribute

Create a branch named `feature/<work item id>-<feature-description>`
