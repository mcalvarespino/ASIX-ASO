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
Buscar-OU -nom MusicCloud -ruta "DC=musiccloud,DC=local"
```
>a part la cridarem  guardant el valro a una variable per veure el seu funcioament de la següent manera:
```powershell
$OU = Buscar-UO -nom $nom -ruta $ruta
```
>en principi ara si la cridem amb les dades que toquen ens retornaria si existeix o no una OU en concret.
>prova de funcionament:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
                                                                                                                        
City                     : 
Country                  : 
DistinguishedName        : OU=MusicCloud,DC=musiccloud,DC=local
LinkedGroupPolicyObjects : {}
ManagedBy                : 
Name                     : MusicCloud
ObjectClass              : organizationalUnit
ObjectGUID               : 306f8b8e-35ee-490e-b7fc-dc989f0a7d9d
PostalCode               : 
State                    : 
StreetAddress            : 

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 

```

>vale si retorna les dades es que funciona si bussquem una qu eno existeix retorna aixo:
```powershell
Buscar-OU -nom provaquenofunciona -ruta "DC=musiccloud,DC=local"
```
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"

```
>logicamet no retorna res i el valor de ou sera NULL ara passem amb la següent funcio de creació;
>anem amb la fucio de creacio de Ou's i borrarem la prova de la crida de l afuncio anterior del script.
>no ficare el codi aqui ja qu ej aesta lescript sino es triga massa a fer tot noems ficare proves com la següent:
>El següent plantejamen tseria executa buscar ou si la troba nof aguis res si no la troba (OU=NULL) executa crear OU amb els parametres.

