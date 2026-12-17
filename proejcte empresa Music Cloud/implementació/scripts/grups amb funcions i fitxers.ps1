param (
    [string]$fitxer = ".\grups.csv"
)
function Buscar-Grup {
    param (
        [string]$nom
    )

    try {
        $grup = Get-ADGroup -Identity $nom -ErrorAction Stop
    }
    catch {
        $grup = $null
    }

    return $grup
}

function Crear-Grup {
    
    param (
        [string]$nom,
        [string]$ruta
    )

    New-ADGroup -Name $nom -SamAccountName $nom -GroupScope Global -GroupCategory Security -Path $ruta -ErrorAction Stop
}

$grups = Import-Csv -Path $fitxer -Delimiter ";"
foreach ($fila in $grups) {
    $nom = $fila.Nom
    $ruta = $fila.Ruta
    try {
        Get-ADOrganizationalUnit -Identity $ruta -ErrorAction Stop | Out-Null
    }
    catch {
        Write-Host "el grup $nom sa saltat per no existeincia de la ruta $ruta"
        continue
    }

    $grup = Buscar-Grup -nom $nom

    if (-not $grup) {
        Crear-Grup -nom $nom -ruta $ruta
    }
    else {
        Write-Host "Ja existeix: $nom"

    }
}
