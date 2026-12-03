param (
    [Parameter(Mandatory=$true)]
    [string[]]$nomOU,
    [string]$ruta = "DC=musiccloud,DC=local"
)

try {
     Get-ADObject -Identity $ruta -ErrorAction Stop | Out-Null
}
catch {
    Write-Host "No puc accedir a la ruta: $ruta"
    return
}


foreach ($nom in $nomOU) {

    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop
    }
    catch {
        $OU = $null
    }

    if (-not $OU) {
        New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
        Write-Host "OU creada: $nom"
    }
    else {
        Write-Host "Ja existeix: $nom"
    }
}