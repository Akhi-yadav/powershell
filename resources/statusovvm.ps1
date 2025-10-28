$ResourceGroupName = "rg1"

$vmName = "vm1"

# Get the VM status
$vmstatus = (Get-AzVM -ResourceGroupName $ResourceGroupName -Name $vmName -Status).Statuses

if ($vmstatus[1].Code -eq "PowerState/running") {
    Write-Output "VM is running"
    Stop-AzVM -ResourceGroupName $ResourceGroupName -Name $vmName -Force
    Write-Output "VM has been stopped"
}
elseif ($vmstatus[1].Code -eq "PowerState/deallocated" -or $vmstatus[1].Code -eq "PowerState/stopped") {
    Write-Output "VM is stopped"
    Start-AzVM -ResourceGroupName $ResourceGroupName -Name $vmName
    Write-Output "VM has been started"
}
else {
    Write-Output "VM is in an unknown state: $($vmstatus[1].Code)"
}