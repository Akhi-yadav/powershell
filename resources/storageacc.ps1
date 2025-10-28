$AccountName= "akstorsgewsnvked"  # Storage account names must be globally unique
$ResourceGroupName= "rg1"
$Location = "East US"
$SkuName = "Standard_LRS"
$Kind = "StorageV2"
$storageAccount = New-AzStorageAccount -ResourceGroupName $ResourceGroupName -Name $AccountName -Location $Location -SkuName $SkuName -Kind $Kind
$storageAccount
# if ($storageAccount -eq $null) {
#     Write-Host "Storage account creation failed."
# } else {
#     Write-Host "Storage account '$AccountName' created successfully in resource group '$ResourceGroupName'."
# }


# Create Storage Account with Hierarchical Namespace enabled (Data Lake Gen2)
New-AzStorageAccount `
    -ResourceGroupName $ResourceGroupName `
    -Name  'akcmejdnkvscwswcs' `
    -Location $Location `
    -SkuName $SkuName `
    -Kind $Kind `
    -EnableHierarchicalNamespace $true