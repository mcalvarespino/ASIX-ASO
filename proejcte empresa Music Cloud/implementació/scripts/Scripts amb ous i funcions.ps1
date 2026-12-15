param (
    [Parameter(Mandatory=$true)]
    [string[]]$nomOU,
    [string]$ruta = "DC=musiccloud,DC=local"
)
function Buscar-OU {
    param (
        [string]$nom,
        [string]$ruta
    )

    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop
    }
    catch {
        $OU = $null
    }

    return $OU

    
}
function Crear-OU {
    param (
        [string]$nom,
        [string]$ruta
    )

    New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
}

try {
    Get-ADObject -Identity $ruta -ErrorAction Stop | Out-Null
}
catch {
    return
}

try {
    Get-ADObject -Identity $ruta -ErrorAction Stop | Out-Null
}
catch {
    return

}

foreach ($nom in $nomOU) {
    $OU = Buscar-OU -nom $nom -ruta $ruta

    if (-not $OU) {
        Crear-OU -nom $nom -ruta $ruta
    }
    else {
    Write-Host "Ja existeix: $nom"
}
}

Write-Host "Aquesta es la prova de que funciona el try catch per aturar lescript"


