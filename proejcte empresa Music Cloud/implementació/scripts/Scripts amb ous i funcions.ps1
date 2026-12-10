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

Buscar-OU -nom provaquenofunciona -ruta "DC=musiccloud,DC=local"

