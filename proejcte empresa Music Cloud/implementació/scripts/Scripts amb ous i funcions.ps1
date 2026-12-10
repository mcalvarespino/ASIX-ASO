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
