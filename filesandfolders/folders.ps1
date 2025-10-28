$path = "C:\Users\BW819SD\DevOps_tutorials\PowerShell_Tutorials\powershell-Demos"

if (-not (Test-Path -Path $path)) {
    New-Item -Path $path -ItemType Directory
} else {
    Write-Host "The directory already exists."
}

$subfolder = "Subfolder1"
$fullPath = Join-Path -Path $path -ChildPath $subfolder
if (-not (Test-Path -Path $fullPath)) {
    New-Item -Path $fullPath -ItemType Directory
} else {
    Write-Host "The subdirectory already exists."
}
# List all directories  
Write-Host "Directories in $path :"
Get-ChildItem -Path $path -Directory

# if (Test-Path -Path $fullPath) {
#     Remove-Item -Path $fullPath -Recurse -Force
# } else {
#     Write-Host "The subdirectory does not exist."
# }

$files = @("file1.txt", "file2.txt", "file3.txt")
foreach ($file in $files){
    $filepath = Join-Path -Path $fullPath -ChildPath $file
    if (-not (Test-Path -Path $filepath)) {
        New-Item -Path $filepath -ItemType File

        Write-Host "The file $file has been created."
        if (Test-Path -Path $filepath) {
            Add-Content -Path $filepath -Value "This is $file created on $(Get-Date)"
            Set-Content -Path $filepath -Value "Overwriting content in $file on $(Get-Date)"
            Write-Host "Content added to $file."
        } else {
            Write-Host "Failed to create $file."
        }
    } else {
        Write-Host "The file $file already exists."
    }
}
# List all files
Get-ChildItem -Path $fullPath -File
###################Search file by name #####################

function Search-FileByName {
    param (
        [string]$DirectoryPath,
        [string[]]$FileName
    )

    if (-Not (Test-Path -Path $DirectoryPath)) {
        Write-Host "The directory '$DirectoryPath' does not exist."
        return
    }

    $files = Get-ChildItem -Path $DirectoryPath -File
    foreach ($name in $FileName) {
        $matchedFiles = $files | Where-Object { $_.Name -like "*$name*" }
        if ($matchedFiles.Count -eq 0) {
            Write-Host "No files found matching '$name' in '$DirectoryPath'."
        } else {
            Write-Host "Files matching '$name' in '$DirectoryPath':"
            $matchedFiles | ForEach-Object { Write-Host $_.Name }
        }
    }
}

# Example usage
$searchNames = @("file1", "file3", "nonexistent")
Search-FileByName -DirectoryPath $fullPath -FileName $searchNames
