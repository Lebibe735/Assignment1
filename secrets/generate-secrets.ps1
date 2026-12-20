
# Generate cryptographically secure passwords for the two databases.
$random = [System.Security.Cryptography.RandomNumberGenerator]::Create()

try {
    $linksBytes = New-Object byte[] 32
    $analyticsBytes = New-Object byte[] 32

    $random.GetBytes($linksBytes)
    $random.GetBytes($analyticsBytes)

    $linksPassword = [Convert]::ToBase64String($linksBytes)
    $analyticsPassword = [Convert]::ToBase64String($analyticsBytes)

    $secretsDirectory = $PSScriptRoot

    [System.IO.File]::WriteAllText(
        (Join-Path $secretsDirectory "links_db_password.txt"),
        $linksPassword
    )

    [System.IO.File]::WriteAllText(
        (Join-Path $secretsDirectory "analytics_db_password.txt"),
        $analyticsPassword
    )

    Write-Host "Database secrets generated successfully."
    Write-Host "Password values were not displayed."
}
finally {
    $random.Dispose()
}
