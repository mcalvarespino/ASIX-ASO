>El plantejament de aquest script seria el següent:
>seria fer un script que rebi la OU i la ruta com al anterior (basicament reaprofitar lanterior) i afeguire dues funcions aprofitan el codi anterior:
>Una que Busqui Ou's per veure si existeixen o no i un altre funcio per crearles primer comprovo ruta si existeix noc reo res sino creo la OU. i no es deuria duplicar res ni res.

>La primera funcio aprofitarem la part del bucle de bsucar ou amb el ty cach i null i farme la funcio:
```powershell
function Buscar-OU {
    param (
        [string]$nom,
        [string]$ruta,
    )

    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop
    }
    catch {
        $OU = $null
    }

    
}
```
>a part la cridarem  guardant el valro a una variable per veure el seu funcioament de la següent manera:
```powershell
$OU = Buscar-UO -nom $nom -ruta $ruta
```
>en principi ara si la cridem amb les dades que toquen ens retornaria si existeix o no una OU en concret.
>prova de funcionament:
```powershell


```
