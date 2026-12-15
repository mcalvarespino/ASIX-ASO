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
>El següent plantejamen tseria executa buscar ou si la troba no faguis res i si no la troba (OU=NULL) executa crear OU amb els parametres.
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
OU creada: ProvaFuncions
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
Ja existeix: ProvaFuncions
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que ara al executar el script amb valors de prova de moment funciona correctament i si tornem a exevutar ens diu que ja existeix com hem fet al script, ara borrarem tornarem a crear i comprovem un altre cop , si funciona ja fdarme el script be
>treiem la proteccio de la ou de prova i la borrem:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Set-ADOrganizationalUnit -Identity "OU=MusicCloud,DC=musiccloud,DC=local" -ProtectedFromAccidentalDeletion $false
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Remove-ADOrganizationalUnit -Identity "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local"                

Confirmar
¿Seguro que quiere realizar esta acción?
Realizando la operación "Remove" en el objetivo "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local".
[S] Sí  [T] Sí a todo  [N] No  [T] No a todo  [S] Suspender  Ayuda (el valor predeterminado es "S"): s
Remove-ADOrganizationalUnit: Acceso denegado.
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 

```
>no ma deixat encara treient la proteccio ara mirarem per que
>he tret la protect de Musiccloud i he de treure la  de OU de prova aixo ha passat per el autocompletado ara ho fare be:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Set-ADOrganizationalUnit -Identity "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local" -ProtectedFromAccidentalDeletion $false
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Remove-ADOrganizationalUnit -Identity "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local"                                     

Confirmar
¿Seguro que quiere realizar esta acción?
Realizando la operación "Remove" en el objetivo "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local".
[S] Sí  [T] Sí a todo  [N] No  [T] No a todo  [S] Suspender  Ayuda (el valor predeterminado es "S"): t
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara tornem a crear i comprovem que funciona
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
OU creada: ProvaFuncions
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1"
Ja existeix: ProvaFuncions
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 

```
>Aqui es veu que torna a funcionar be aixi que borrem i donem la prova per acabada ara anem a acabar el script.
>ara hem provat que no tingui ningun error que impedeixi la execució del script i hem borrat la prova un altre cop:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1" -nom ProvaFuncions -ruta "OU=MusicCloud,DC=musiccloud,DC=local"                                                                                                    
OU creada: ProvaFuncions
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> set-ADOrganizationalUnit -Identity "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local" -ProtectedFromAccidentalDeletion $false
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> remove-ADOrganizationalUnit -Identity "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local"                                     

Confirmar
¿Seguro que quiere realizar esta acción?
Realizando la operación "Remove" en el objetivo "OU=ProvaFuncions,OU=MusicCloud,DC=musiccloud,DC=local".
[S] Sí  [T] Sí a todo  [N] No  [T] No a todo  [S] Suspender  Ayuda (el valor predeterminado es "S"): t
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara hem de afeguir el bucle per crear varies una comprovacio de ruta per que sigui sempre idampotent i cambiar els parametre nom per que reubi llista com lanterior i ja estaria acabat fent proves ital.
>provem la llista de noms i el bucle que hem fet;
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1" -nomOU ProvaFuncions1,ProvaFuncions2 -ruta "OU=MusicCloud,DC=musiccloud,DC=local"
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1" -nomOU ProvaFuncions1,ProvaFuncions2 -ruta "OU=MusicCloud,DC=musiccloud,DC=local"
Ja existeix: ProvaFuncions1
Ja existeix: ProvaFuncions2
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>com he tret que digui OU creada etc no surt pero en principi esta creada i si tornem a executar he deixat el text de ja existeix pero ho comprovarem igualment si sa creat:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Get-ADOrganizationalUnit -Filter * -SearchBase "OU=MusicCloud,DC=musiccloud,DC=local" -SearchScope OneLevel |
>>     Select-Object Name,DistinguishedName

Name           DistinguishedName
----           -----------------
Equips         OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local
Grups          OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
ProvaFuncions1 OU=ProvaFuncions1,OU=MusicCloud,DC=musiccloud,DC=local
ProvaFuncions2 OU=ProvaFuncions2,OU=MusicCloud,DC=musiccloud,DC=local
Usuaris        OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que san creat les proves i ara les borrarem

>la ultima prova que farem sera ficar una ruta inexistent i veure si funciona correctament el try catch que hem fet per parar lescript si la ruta no existeix:
afeguirem aixo al final de lescript si no surt es que satura avans;
```powershell

Write-Host "Aquesta es la prova de que funciona el try catch per aturar lescript"

```
>fent la prova be i mal surt lo següent amb una ou que ja existeix amb ruta be i malament:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1" -nomOU Prova -ruta "OU=MMusicCloud,DC=musiccloud,DC=local"
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\Scripts amb ous i funcions.ps1" -nomOU Prova -ruta "OU=MusicCloud,DC=musiccloud,DC=local" 
Aquesta es la prova de que funciona el try catch per aturar lescript
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
