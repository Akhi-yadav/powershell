function Count_Files {
    param(
        [string]$directoryPath
    )
    if( -not (Test-Path -Path $directoryPath) ) {
        Write-Host "The directory $directoryPath does not exist."
        return
    }
    #get the count of the files in hte directory
    $filecount =(Get-ChildItem -Path $directoryPath -File).Count
    Write-Host "The directory $directoryPath contains $filecount files."

}
# Example usage
$path = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos\Subfolder1"
Count_Files -directoryPath $path


##############List files with the specific extension
function FilesWithExtensions{
    param (
        [string]$directoryPath,
        [string[]]$extension
    )

    if(-not(Test-Path -Path $directoryPath)){
        Write-Host "The directory $directoryPath deos not exist."
        return
    }

    foreach($ext in $extension){
        Write-Host "Files with extension $ext in directory $directoryPath :"
        $files = Get-ChildItem -Path $directoryPath -File | Where-Object { $_.Extension -eq $ext}

        if($files.Count -eq 0){
            Write-Host "No files with extension $ext found in $directoryPath"
        } else {
            $files | ForEach-Object { Write-Host $_.Name }
        }

    }

}

# Example usage 
$path = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos\Subfolder1"
$extensions = @(".txt", ".log",".csv")
FilesWithExtensions -directoryPath $path -extension $extensions


####################SOrt files by size  ###########a######
function SortFiles {
    param (
        [string]$DirectoryPath,
        [string]$SortBy = "Date" # Options: "Date" or "Size"
    )

    if (-Not (Test-Path -Path $DirectoryPath)) {
        Write-Host "The directory '$DirectoryPath' does not exist."
        return
    }

    $files = Get-ChildItem -Path $DirectoryPath -File
    if ($SortBy -eq "Date") {
        $files = $files | Sort-Object LastWriteTime
    } elseif ($SortBy -eq "Size") {
        $files = $files | Sort-Object Length
    }

    Write-Host "Files sorted by  $SortBy :"
    $files | ForEach-Object { Write-Host "$($_.Name) - $($_.LastWriteTime) - $($_.Length) bytes" }
}
# Example usage 

$path = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos\Subfolder1"    
SortFiles -DirectoryPath $path -SortBy "Size"
SortFiles -DirectoryPath $path -SortBy "Date"