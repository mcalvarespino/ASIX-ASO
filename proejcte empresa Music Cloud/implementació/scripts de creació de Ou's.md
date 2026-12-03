# Scripts de creació de UO

> cada script parteix de l'anterior i vaig canviant el que demana cada punt.

## 1. Nom i ruta fixos

> primer faig el script amb el nom i la ruta en variables, com a l'exemple dels apunts. Si la UO ja existeix no la torna a crear.

Script: [crear_uo_01.ps1](scripts/crear_uo_01.ps1)

```powershell
$nomOU = "MusicCloud"
$ruta = "DC=musiccloud,DC=local"
```

> per provar-lo ficarem la següent comanda:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_01.ps1
Ja existeix: MusicCloud
PS C:\Users\Administrador> Get-ADOrganizationalUnit -Identity "OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name

Name
----
MusicCloud

PS C:\Users\Administrador>
```

> MusicCloud ja estava creada de la practica anterior i el script la detecta.

## 2. Nom variable

> parteixo del primer i nomes canvio el nom per un argument. La ruta segueix fixa.

Script: [crear_uo_02.ps1](scripts/crear_uo_02.ps1)

```powershell
$nomOU = $args[0]
$ruta = "DC=musiccloud,DC=local"
```

> per provar un altre nom ficarem aquesta comanda:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_02.ps1 ProvesScripts
Creada: ProvesScripts
PS C:\Users\Administrador> Get-ADOrganizationalUnit -Identity "OU=ProvesScripts,DC=musiccloud,DC=local" | Select-Object Name,DistinguishedName

Name          DistinguishedName
----          -----------------
ProvesScripts OU=ProvesScripts,DC=musiccloud,DC=local

PS C:\Users\Administrador>
```

> el nom ja no esta escrit dins del script, el passem quan l'executem. Farem servir aquesta UO per les proves següents.

## 3. Nom i ruta variables

> ara modifico el segon i tambe passo la ruta com a argument.

Script: [crear_uo_03.ps1](scripts/crear_uo_03.ps1)

```powershell
$nomOU = $args[0]
$ruta = $args[1]
```

> per crear una UO dins de ProvesScripts ficarem aquesta comanda:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_03.ps1 ProvaRuta "OU=ProvesScripts,DC=musiccloud,DC=local"
Creada: ProvaRuta
PS C:\Users\Administrador> Get-ADOrganizationalUnit -Identity "OU=ProvaRuta,OU=ProvesScripts,DC=musiccloud,DC=local" | Select-Object Name,DistinguishedName | Format-List

Name              : ProvaRuta
DistinguishedName : OU=ProvaRuta,OU=ProvesScripts,DC=musiccloud,DC=local

PS C:\Users\Administrador>
```

> aqui es veu que l'ha creat a la ruta que li hem passat. En aquest script encara importa l'ordre: primer el nom i despres la ruta.

## 4. L'ordre dels arguments no importa

> parteixo del tercer i canvio els args per param, com a l'exemple del profe. Ara els arguments tenen nom.

Script: [crear_uo_04.ps1](scripts/crear_uo_04.ps1)

```powershell
param (
    [string]$nomOU,
    [string]$ruta
)
```

> per comprovar-ho executarem el script amb els dos ordres:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_04.ps1 -nomOU ProvaOrdre -ruta "OU=ProvesScripts,DC=musiccloud,DC=local"
Creada: ProvaOrdre
PS C:\Users\Administrador> .\scripts\crear_uo_04.ps1 -ruta "OU=ProvesScripts,DC=musiccloud,DC=local" -nomOU ProvaOrdre
Ja existeix: ProvaOrdre
PS C:\Users\Administrador>
```

> funciona amb els dos ordres. A la segona execucio detecta la mateixa UO i no la duplica.

## 5. Nom obligatori i ruta per defecte

> modifico el quart posant el nom obligatori. Si no passo ruta, fa servir el domini musiccloud.local.

Script: [crear_uo_05.ps1](scripts/crear_uo_05.ps1)

```powershell
param (
    [Parameter(Mandatory=$true)]
    [string]$nomOU,
    [string]$ruta = "DC=musiccloud,DC=local"
)
```

> per provar la ruta per defecte i el nom obligatori ficarem aquestes comandes:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_05.ps1 -nomOU MusicCloud
Ja existeix: MusicCloud
PS C:\Users\Administrador> .\scripts\crear_uo_05.ps1

cmdlet crear_uo_05.ps1 en la posición 1 de la canalización de comandos
Proporcione valores para los parámetros siguientes:
nomOU: ProvaNomObligatori
Creada: ProvaNomObligatori
PS C:\Users\Administrador> Get-ADOrganizationalUnit -Identity "OU=ProvaNomObligatori,DC=musiccloud,DC=local" | Select-Object Name,DistinguishedName | Format-List

Name              : ProvaNomObligatori
DistinguishedName : OU=ProvaNomObligatori,DC=musiccloud,DC=local

PS C:\Users\Administrador>
```

> si no escric el nom, el demana. La UO s'ha creat directament al domini perquè no he passat cap ruta.

## 6. Comprovar la ruta i crear nomes si falta

> parteixo del cinque. Primer comprovo que la ruta existeix i que es el domini o una UO. Despres busco la UO per la seva ruta completa. Si no existeix, la creo.

Script: [crear_uo_06.ps1](scripts/crear_uo_06.ps1)

> per provar que es pot repetir ficarem aquestes comandes:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU ProvaSimple -ruta "OU=ProvesScripts,DC=musiccloud,DC=local"
Creada: ProvaSimple
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU ProvaSimple -ruta "OU=ProvesScripts,DC=musiccloud,DC=local"
Ja existeix: ProvaSimple
PS C:\Users\Administrador>
```

> ara provo una ruta que no existeix i noms incorrectes. Si fallen la ruta i el nom, primer avisa de la ruta:

```powershell
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU " " -ruta "OU=NoExisteix,DC=musiccloud,DC=local"
No puc accedir a la ruta: OU=NoExisteix,DC=musiccloud,DC=local
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU " "
Escriu nomes el nom, sense OU= i sense deixar-lo buit.
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU "OU=Prova"
Escriu nomes el nom, sense OU= i sense deixar-lo buit.
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU Prova -ruta "CN=Users,DC=musiccloud,DC=local"
La ruta ha de ser el domini o una UO.
PS C:\Users\Administrador> .\scripts\crear_uo_06.ps1 -nomOU Prova -ruta " "
No puc accedir a la ruta:
PS C:\Users\Administrador>
```

> es idempotent: si el torno a executar no duplica la UO.

## 7. Crear la UO i les seves filles

>Per fer aquet primer farem el plantejament:
>Jo el que faria seria: Primer comprovare que la ruta existeix, Despres mirarem si la UO principal ja esta creada i si falta la crearem, a le shores un cop estigui la principal que volem crear les filles ja existeixi o lhaguem creat farem les filles que estan a baix 

>per començar farem la creacio de la principal simple:

>primer copiarem el script del 6 a un nou i començarem a editarlo
> primer he copiat el script 6 al 7. Canviare el nom per una llista de noms i ficare la cerca i la creacio dins d’un foreach.
>cambiiarem [string]$nomOU, per [string[]]$nomOU, per que pugui rebre una llista en cambi de un sol per començar.

>al server executarem el script 07 per provarlo amb el parametre nomou cambiat per rebre llista:
```powershell

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU MusicCloud        
Ja existeix: MusicCloud                                                                                                 
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
 ```
 >ara per comprovar que reb diversos noms ho farem afeguitn temproalment aquestes linies al codi:
 ```powershell
 Write-Host "Noms rebuts:" $nomOU
Write-Host "Quantitat:" $nomOU.Count
return

 ```
>aqui es veu que ho reb be seguidament treurem la prova del codi:
```powershell
Ja existeix: MusicCloud                                                                                                 
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU Prova1,Prova2
Noms rebuts: Prova1 Prova2
Quantitat: 2
```
> com es veu al ps1 he afeguit un bucle abaix treient la comprovacio del trim i fent que en cambi de crear una ou fagui un buble foreach reocorreguent tots els nosm proporcionats i creantlos he fet la prova pertinent i funciona corectament;
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU Prova1,Prova2
Creada: Prova1
Creada: Prova2
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU Prova1,Prova2
Ja existeix: Prova1
Ja existeix: Prova2
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara falta que pugi crear descendents que ho farem indicantli altres rutes
> primer he executat el script amb MusicCloud i mha dit que ja existeix. Ara la borrare i provare de crear-la una altra vegada.
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU MusicCloud
Ja existeix: MusicCloud
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ma sortit error al borrarles per que no he fet lo de treure el antieliminacio de ous:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Remove-ADOrganizationalUnit -Identity "OU=MusicCloud,DC=musiccloud,DC=local" -Confirm:$false
Remove-ADOrganizationalUnit: Acceso denegado.
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 

```
>ara el treurem i les borrem:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Set-ADOrganizationalUnit -Identity "OU=MusicCloud,DC=musiccloud,DC=local" -ProtectedFromAccidentalDeletion $false
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara borrem ital...
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Remove-ADOrganizationalUnit -Identity "OU=MusicCloud,DC=musiccloud,DC=local" -Confirm:$false
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara crearem varies ous dins de la principal Musiccloud i despres tornem a executar creant 2 dins de equips (servers i clients):
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU Usuaris,Equips,Grups -ruta "OU=MusicCloud,DC=musiccloud,DC=local"
OU creada: Usuaris
OU creada: Equips
OU creada: Grups
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU Clients,Servidors -ruta "OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local"
OU creada: Clients
OU creada: Servidors
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> .\crear_ou_07.ps1 -nomOU Clients,Servidors -ruta "OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local"
Ja existeix: Clients
Ja existeix: Servidors
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```


 >es veu que ens diu que ja existeixen i qeu san creat tal com deurien:
 ```powershell
 Equips     OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local
Clients    OU=Clients,OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local
Servidors  OU=Servidors,OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local
Grups      OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```