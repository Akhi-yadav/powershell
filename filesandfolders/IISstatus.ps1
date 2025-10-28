function Get-IISStatus {
   $iisservice= Get-Service -Name 'W3SVC' -ErrorAction SilentlyContinue
    if ($iisservice.Status -eq 'Running') {
         Write-Host "IIS is running."
    } else {
         Write-Host "IIS is not running."

    }
}

Get-IISStatus

