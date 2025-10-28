# Define Variables
$adminUsername = 'azureuser'
$adminPassword = 'P@ssword1234'  # Ensure this meets complexity requirements
$osDiskName = 'osdisk1'
$publisherName = 'MicrosoftWindowsServer'
$offer = 'WindowsServer'
$sku = '2019-Datacenter'
$version = 'latest'

# Create VM Configuration
$vmConfig = New-AzVMConfig -VMName $vmName -VMSize $vmSize

# Configure Operating System
$vmConfig = Set-AzVMOperatingSystem `
    -VM $vmConfig `
    -Windows `
    -ComputerName $vmName `
    -Credential (New-Object System.Management.Automation.PSCredential($adminUsername, (ConvertTo-SecureString $adminPassword -AsPlainText -Force))) `
    -ProvisionVMAgent `
    -EnableAutoUpdate

# Set the Source Image
$vmConfig = Set-AzVMSourceImage `
    -VM $vmConfig `
    -PublisherName $publisherName `
    -Offer $offer `
    -Skus $sku `
    -Version $version

# Add Network Interface
$nicId = (Get-AzNetworkInterface -Name $networkinterfaceName -ResourceGroupName $ResourceGroupName).Id
$vmConfig = Add-AzVMNetworkInterface -VM $vmConfig -Id $nicId

# Configure OS Disk (Use Managed Disk)
$vmConfig = Set-AzVMOSDisk `
    -VM $vmConfig `
    -Name $osDiskName `
    -CreateOption FromImage `
    

# Create the Virtual Machine
$vm = New-AzVM `
    -ResourceGroupName $ResourceGroupName `
    -Location $Location `
    -VM $vmConfig

# Check if VM Creation Succeeded
if ($vm -eq $null) {
    Write-Host "Virtual machine creation failed."
} else {
    Write-Host "Virtual machine created successfully."
}



# # Login to Azure (if not already authenticated)
# Connect-AzAccount

# # Variables - customize as needed
# $ResourceGroupName = "myResourceGroup"
# $Location = "East US"
# $VmName = "myVM"
# $VmSize = "Standard_DS1_v2"
# $VnetName = "myVnet"
# $SubnetName = "mySubnet"
# $PublicIpName = "myPublicIp"
# $NicName = "myNic"
# $ImagePublisher = "MicrosoftWindowsServer"
# $ImageOffer = "WindowsServer"
# $ImageSku = "2019-Datacenter"
# $AdminUser = "azureuser"
# $Password = "P@ssw0rd1234" # Use a secure password in production

# # Create resource group (if it doesn't exist)
# if (-not (Get-AzResourceGroup -Name $ResourceGroupName -ErrorAction SilentlyContinue)) {
#     New-AzResourceGroup -Name $ResourceGroupName -Location $Location
# }

# # Create subnet configuration
# $SubnetConfig = New-AzVirtualNetworkSubnetConfig -Name $SubnetName -AddressPrefix "10.0.0.0/24"

# # Create virtual network
# $Vnet = New-AzVirtualNetwork -Name $VnetName -ResourceGroupName $ResourceGroupName -Location $Location -AddressPrefix "10.0.0.0/16" -Subnet $SubnetConfig

# # Create public IP address
# $PublicIp = New-AzPublicIpAddress -Name $PublicIpName -ResourceGroupName $ResourceGroupName -Location $Location -AllocationMethod Dynamic

# # Get subnet
# $Subnet = $Vnet.Subnets[0]

# # Create network interface
# $Nic = New-AzNetworkInterface -Name $NicName -ResourceGroupName $ResourceGroupName -Location $Location -SubnetId $Subnet.Id -PublicIpAddressId $PublicIp.Id

# # Define VM credentials
# $Cred = New-Object System.Management.Automation.PSCredential ($AdminUser, (ConvertTo-SecureString $Password -AsPlainText -Force))

# # Create VM configuration
# $VmConfig = New-AzVMConfig -VMName $VmName -VMSize $VmSize |
#     Set-AzVMOperatingSystem -Windows -ComputerName $VmName -Credential $Cred -ProvisionVMAgent -EnableAutoUpdate |
#     Set-AzVMSourceImage -PublisherName $ImagePublisher -Offer $ImageOffer -Skus $ImageSku -Version "latest" |
#     Add-AzVMNetworkInterface -Id $Nic.Id

# # Create the VM
# New-AzVM -ResourceGroupName $ResourceGroupName -Location $Location -VM $VmConfig