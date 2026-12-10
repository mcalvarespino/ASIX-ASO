function Buscar-OU {
    param (
        [string]$nom,
        [string]$ruta,
    )

    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop
    }
    catch {
        $OU = $null
    }

    
}

$OU = Buscar-UO -nom $nom -ruta $ruta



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



    if (-not $OU) {
        New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
        Write-Host "OU creada: $nom"
    }
    else {
        Write-Host "Ja existeix: $nom"
    }
}