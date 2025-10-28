$AccountName= "akstorsgewsnvked"  # Storage account names must be globally unique
$ResourceGroupName= "rg1"
$Location = "East US"
$fileshareName = "myfiles"
$storageAccount = Get-AzStorageAccount -ResourceGroupName $ResourceGroupName -Name $AccountName
# $fileshare = New-AzStorageShare -Name $fileshareName -Context $storageAccount.Context
#splatting........
$FileShareObject =@{
    Name = $fileshareName
    Context = $storageAccount.Context
}
$fileshare = New-AzStorageShare @FileShareObject
$fileshare

$DirectoryObject =@{
    ShareName = $fileshareName
    Context = $storageAccount.Context
    Path = "mydir"
}
$directory = New-AzStorageDirectory @DirectoryObject
$directory