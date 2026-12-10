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
        [string]$rutars
    )

    New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
}

$nom = "ProvaFuncions"
$ruta = "OU=MusicCloud,DC=musiccloud,DC=local"

$OU = Buscar-OU -nom $nom -ruta $ruta
if (-not $OU) {
    Crear-OU -nom $nom -ruta $ruta
    Write-Host "OU creada: $nom"
}
else {
    Write-Host "Ja existeix: $nom"
}