#sisè:
#el script ha de funcionar en totes le situacions valorant tots els casos no ficar Ou etc.

param (
    [Parameter(Mandatory=$true)]
    [string[]]$nomOU,
    [string]$ruta = "DC=musiccloud,DC=local"
)

try {
    # primer comprovo que la ruta existeix.
    $pare = Get-ADObject -Identity $ruta -ErrorAction Stop
}
catch {
    Write-Host "No puc accedir a la ruta: $ruta"
    return
}

if ($pare.ObjectClass -ne "domainDNS" -and $pare.ObjectClass -ne "organizationalUnit") {
    Write-Host "La ruta ha de ser el domini o una UO."
    return
}

foreach ($nom in $nomOU) {

    # busco la UO que toca en aquesta per saber si la creo o no.
    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop
    }
    catch {
        $OU = $null
    }

    # si falta, la creo.
    if (-not $OU) {
        New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
        Write-Host "Creada: $nom"
    }
    else {
        Write-Host "Ja existeix: $nom"
    }
}