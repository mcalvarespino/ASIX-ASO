param (
    [Parameter(Mandatory=$true)]
    [string]$nom,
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

$OU = Buscar-OU -nom $nom -ruta $ruta
if (-not $OU) {
    Crear-OU -nom $nom -ruta $ruta
    Write-Host "OU creada: $nom"
}
else {
    Write-Host "Ja existeix: $nom"
}