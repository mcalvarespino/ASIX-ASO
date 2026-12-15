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

