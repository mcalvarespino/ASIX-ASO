param (
    [Parameter(Mandatory=$true)]
    [string[]]$nomGrup,
    [string]$ruta = "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local"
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


