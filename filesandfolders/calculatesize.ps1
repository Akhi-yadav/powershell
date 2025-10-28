function CalculateTotalSize {
    param (
        [string]$DirectoryPath
    )

    if (-Not (Test-Path -Path $DirectoryPath)) {
        Write-Host "The directory '$DirectoryPath' does not exist."
        return
    }

    $totalSize = (Get-ChildItem -Path $DirectoryPath -File | Measure-Object -Property Length -Sum).Sum
    Write-Host "Total size of files in '$DirectoryPath': $totalSize bytes."
}
#example usage
CalculateTotalSize -DirectoryPath "C:\ExamplePath\Subfolder1"   

#####Rename files in bulk by adding a prefix to each file name #########
function Rename-FilesInBulk {
    param (
        [string]$DirectoryPath,
        [string]$Prefix
    )

    if (-Not (Test-Path -Path $DirectoryPath)) {
        Write-Host "The directory '$DirectoryPath' does not exist."
        return
    }

    Get-ChildItem -Path $DirectoryPath -File | ForEach-Object {
        $newName = "$Prefix$($_.Name)"
        Rename-Item -Path $_.FullName -NewName $newName
        Write-Host "Renamed file: $($_.Name) to $newName"
    }
}

########monitoer directory for changes #########
function MonitorDirectory {
    param (
        [string]$DirectoryPath
    )

    if (-Not (Test-Path -Path $DirectoryPath)) {
        Write-Host "The directory '$DirectoryPath' does not exist."
        return
    }

    Register-ObjectEvent -InputObject (Get-Item $DirectoryPath) -EventName "Changed" -Action {
        Write-Host "Change detected in directory: $DirectoryPath"
    }
}