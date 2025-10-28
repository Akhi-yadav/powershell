$AccountName= "akstorsgewsnvked"  # Storage account names must be globally unique
$ResourceGroupName= "rg1"
$Location = "East US"
$ContainerName = "tfstate"
$storageAccount = Get-AzStorageAccount -ResourceGroupName $ResourceGroupName -Name $AccountName
$container = New-AzStorageContainer -Name $ContainerName -Context $storageAccount.Context -Permission Off
$container

$BlobObject =@{
    Filelocation ="text.text"
    ObjectName = "text.ps1"
}
Set-AzStorageBlobContent -Context $storageAccount.Context -Container $ContainerName `
-File  $BlobObject.Filelocation -Blob $BlobObject.ObjectName

$containers =@( "cona", "conb","conc")

foreach($con in $containers){
    $container= New-AzStorageContainer -Name $con -Context $storageAccount.context
}