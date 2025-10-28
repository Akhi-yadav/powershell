$path = "C:\Users\BW819SD\OneDrive - EY\Desktop\ITTS\PERisk"
if (-not(Test-Path $path)){
    New-Item -Path $path -ItemType Directory
} else {
    Write-Host "The directory already exists."
}

$subfolder = "Subfolder1"
$fullpath =Join-Path -Path $path -ChildPath $subfolder

if (-not(Test-Path $fullpath)){
    New-Item -Path $fullpath -ItemType Directory
} else {
    Write-Host "The subdirectory already exists."
}

$files = @("file1.txt", "file2.txt", "file3.txt")
foreach($file in $files){
    $filepath =Join-Path -Path $fullpath -ChildPath $file
    if(-not(Test-Path $filepath)){
        New-Item -Path $filepath -ItemType File
    }
}
