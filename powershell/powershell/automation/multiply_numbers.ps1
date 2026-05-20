function Multiply-Numbers {
    param (
        [CmdletBinding()]
        [Parameter(Mandatory=$true)]
        [int]$Number1,
        [Parameter(Mandatory=$true)]
        [int]$Number2
    )
    
    $result = $Number1 * $Number2
    Write-Output "The result of multiplying $Number1 and $Number2 is: $result"
}

Multiply-Numbers -Number1 10 -Number2 5