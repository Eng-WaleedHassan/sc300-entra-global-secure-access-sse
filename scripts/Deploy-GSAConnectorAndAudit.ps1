<#
.SYNOPSIS
    Validates outbound HTTPS connectivity for Entra Private Network Connectors and audits GSA client status.
#>
$endpoints = @("login.microsoftonline.com","*.msappproxy.net","*.globalsecureaccess.microsoft.com")
foreach ($ep in $endpoints) {
    $hostTest = $ep.Replace("*.","")
    $res = Test-NetConnection -ComputerName $hostTest -Port 443
    [PSCustomObject]@{ Endpoint=$hostTest; Tcp443Succeeded=$res.TcpTestSucceeded; RemoteIP=$res.RemoteAddress }
} | Format-Table -AutoSize
Get-Service -Name "GlobalSecureAccess*" -ErrorAction SilentlyContinue | Format-Table Name, Status, StartType
