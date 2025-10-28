# Connect-AzAccount
# $appid = "your-app-id"
# $appsecret= "your-app-secret"
# $secureAppSecret = ConvertTo-SecureString $appsecret -AsPlainText -Force
# $tenantid= "your-tenant-id"
# $cred = New-Object System.Management.Automation.PSCredential($appid, $secureAppSecret)
# Connect-AzAccount -ServicePrincipal -Credential $cred -Tenant $tenantid
$rgname= "rg1"
$location = "East US"
$rg = New-AzResourceGroup -Name $rgname -Location $location
if ($rg -eq $null) {
    Write-Host "Resource group creation failed."
} else {
    Write-Host "Resource group '$rgname' created successfully in '$location'."
}

 