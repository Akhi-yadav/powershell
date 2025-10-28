function DeleteOldFiles{
    param(
        [string]$directoryPath,
        [int]$daysOld
    )
    if(-not(Test-Path -Path $directoryPath)){
        Write-Host "The directory $directoryPath does not exist."
        return
    }
    $currentDate = Get-Date
    $files = Get-ChildItem -Path $directoryPath -File
    foreach($file in $files){
        $fileAge = ($currentDate - $file.LastWriteTime).Days
        if($fileAge -gt $daysOld){
            Remove-Item -Path $file.FullName -Force
            Write-Host "Deleted file: $($file.Name) which was $fileAge days old."
        }
    }

}

# Example usage 
$path = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos\Subfolder1"
$days = 30
DeleteOldFiles -directoryPath $path -daysOld $days

########Move files older than certain days to another directory########
function MoveOldFiles{
    param(
        [string]$sourceDirectory,
        [string]$destinationDirectory,
        [int]$daysOld
    )
    if(-not(Test-Path -Path $sourceDirectory)){
        Write-Host "The source directory $sourceDirectory does not exist."
        return
    }
    if(-not(Test-Path -Path $destinationDirectory)){
        New-Item -Path $destinationDirectory -ItemType Directory
        Write-Host "The destination directory $destinationDirectory has been created."
    }

    $currentDate = Get-Date
    $files = Get-ChildItem -Path $sourceDirectory -File
    foreach($file in $files){
        $fileAge = ($currentDate - $file.LastWriteTime).Days
        if($fileAge -gt $daysOld){
            $destinationPath = Join-Path -Path $destinationDirectory -ChildPath $file.Name
            Move-Item -Path $file.FullName -Destination $destinationPath -Force
            Write-Host "Moved file: $($file.Name) which was $fileAge days old to $destinationDirectory."
        }
    }

}
# Example usage

$sourcePath = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos\Subfolder1"
$destinationPath = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos\OldFiles"
$days = 1
MoveOldFiles -sourceDirectory $sourcePath -destinationDirectory $destinationPath -daysOld $days

