param (
    [string]$fitxer = ".\ous.csv"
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



if (-not (Test-Path $fitxer)) {
    return
}

$ous = Import-Csv -Path $fitxer -Delimiter ";"

foreach ($fila in $ous) {
    $nom = $fila.nomOU
    $ruta = $fila.ruta

    try {
        Get-ADObject -Identity $ruta -ErrorAction Stop | Out-Null
    }
    catch {
        continue
    }

    $OU = Buscar-OU -nom $nom -ruta $ruta

if (-not $OU) {
    try {
        Crear-OU -nom $nom -ruta $ruta
    }
    catch {
        Write-Warning "No s'ha pogut crear la OU $nom"
        continue
    }
}
else {
    Write-Host "Ja existeix: $nom"
}
}
