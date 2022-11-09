param (
    $ResourceGroupName,
    $Location,
    $TemplateFile,
    $TemplateParameterFile,
    $EnvironmentAbbreviation
)

$DeploymentName = (([io.path]::GetFileNameWithoutExtension($TemplateFile)) + '-' + ((Get-Date).ToUniversalTime()).ToString('MMdd-HHmm'))

az deployment group create -n $DeploymentName -g $ResourceGroupName --template-file $TemplateFile --parameters $TemplateParameterFile
