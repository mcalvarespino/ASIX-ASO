>Vale el plantejament daqui seria el mateix que el de ous amb funcions pero en cambi que agafi els noms de el parametre que li passem que ho fagui de un fitxer definit adalt, primer provarem a crear el fitxer ficarlo a parametres i mirarlo des del script.

>he creat el fitxer i el llisto amb aixo;
```powershell
$ous = Import-Csv -Path $fitxer -Delimiter ";"
$ous
```
>ara executem:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"

nomOU   ruta
-----   ----
Usuaris OU=MusicCloud,DC=musiccloud,DC=local
Equips  OU=MusicCloud,DC=musiccloud,DC=local
Grups   OU=MusicCloud,DC=musiccloud,DC=local

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara fem bucle que separi les dades i comprovem:
```powershell
$ous = Import-Csv -Path $fitxer -Delimiter ";"

foreach ($fila in $ous) {
    $nom = $fila.nomOU
    $ruta = $fila.ruta

    Write-Host "Nom: $nom"
    Write-Host "Ruta: $ruta"
}
```
>la prova:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Nom: Usuaris
Ruta: OU=MusicCloud,DC=musiccloud,DC=local
Nom: Equips
Ruta: OU=MusicCloud,DC=musiccloud,DC=local
Nom: Grups
Ruta: OU=MusicCloud,DC=musiccloud,DC=local
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que funciona de manera correcte, ara passem a crear les ous ital amb les comprovacions pertinents...
>ara hem afeguit la part del bucle per mirar si existeixen les ous i pe rla prova direm si sa troba t o no la ou:
crearem la OU pera al csv i mirem:
nomOU;ruta
Usuaris;OU=MusicCloud,DC=musiccloud,DC=local
Equips;OU=MusicCloud,DC=musiccloud,DC=local
Grups;OU=MusicCloud,DC=musiccloud,DC=local
Pera;OU=MusicCloud,DC=musiccloud,DC=local
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: Usuaris                                                                                                    
Ja existeix: Equips
Ja existeix: Grups
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: Usuaris
Ja existeix: Equips
Ja existeix: Grups
No s'ha trobat: Pera
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que de moment funciona correctament.
>ara cambiem el no sa troabt per la funcio de crear ou executem 2 vegades i veiem que funciona correctament:
```powershell
Ja existeix: Grups
No s'ha trobat: Pera
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: Usuaris
Ja existeix: Equips
Ja existeix: Grups
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: Usuaris
Ja existeix: Equips
Ja existeix: Grups
Ja existeix: Pera
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
> vale ara afeguirem al csv totes les ous i comprovarem el seu funcionament(ficarem ous amb ruta inexistent), i existent per comprovar el funcionament del continue que hem implementat per que es salti una si laruta noe xisteix.

nomOU;ruta
MusicCloud;DC=musiccloud,DC=local
Usuaris;OU=MusicCloud,DC=musiccloud,DC=local
Interns;OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local
Externs;OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local
Grups;OU=MusicCloud,DC=musiccloud,DC=local
Equips;OU=MusicCloud,DC=musiccloud,DC=local
Servidors;OU=MusicCloud,DC=musiccloud,DC=local
Comptes_de_servei;OU=MusicCloud,DC=musiccloud,DC=local

```powershell
Ja existeix: MusicCloud                                                                                                 
Ja existeix: Usuaris
Ja existeix: Grups
Ja existeix: Equips
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: MusicCloud
Ja existeix: Usuaris
Ja existeix: Interns
Ja existeix: Externs
Ja existeix: Grups
Ja existeix: Equips
Ja existeix: Servidors
Ja existeix: Comptes_de_servei
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
> ara afeguirem errors per veure si sels salta temporalment cada cop que es salti algo fiarme un misatge com ou saltada o algo aixi
Comptes_de_servei;OU=MMusicCloud,DC=musiccloud,DC=local
Comptes_de_servei;OU=aaMusicCloud,DC=musiccloud,DC=local
>hem afeguit 2 ous amb ruta inexistent ara executem i comprovem si surt lo següent que hem ficat al codi;
```powershell
    catch {
        Write-Host "OU saltada: $nom. No puc accedir a la ruta: $ruta"
        continue
    }
```
>aqui es veu que quan es salta una ou diu Ou saltada:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: MusicCloud
Ja existeix: Usuaris
Ja existeix: Interns
Ja existeix: Externs
Ja existeix: Grups
Ja existeix: Equips
Ja existeix: Servidors
Ja existeix: Comptes_de_servei
OU saltada: Comptes_de_servei. No puc accedir a la ruta: OU=MMusicCloud,DC=musiccloud,DC=local
OU saltada: Comptes_de_servei. No puc accedir a la ruta: OU=aaMusicCloud,DC=musiccloud,DC=local
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ja tenim la estructura de ous creada i funciona correctament les proves que hem anat fent com es veu.
>ara hem fet la prova de si noe xisteix el fitxer de creacio y peta:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Import-Csv: C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts\ous amb funcions i fitxers.ps1:34:8
Line |
  34 |  $ous = Import-Csv -Path $fitxer -Delimiter ";"
     |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     | Could not find file 'C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts\oaus.csv'.
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>Per solucionar aixo pararem el script si la ruta noe xisteix per qu eno dongui lerror comprovant avans el fitxer.

>vale ara ficarem la ruta de un grup a la creaciod e Ou's per que pasi l aprova de la ruta en principi donaria error, la solucio seria un try catch com surt als apunts, pero farme la prova igualment per documentarla i cambiar el codi despres.
>ficarem aixo al csv de ous:ProvaError;CN=GRP_Direccio,OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
```powershell
Ja existeix: Usuaris
Ja existeix: Interns
Ja existeix: Externs
Ja existeix: Grups
Ja existeix: Equips
Ja existeix: Servidors
Ja existeix: Comptes_de_servei
New-ADOrganizationalUnit: C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts\ous amb funcions i fitxers.ps1:28:5
Line |
  28 |      New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
     |      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     | No se puede agregar el objeto porque el principal del objeto no está en la lista de posibles superiores.
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que peta pwer que no gestiomen la creacio de Ou's amb el try catch com es deuria de fer aixi que ho cambiem sense tocar el csv i veiem com es comporta lescript.
```powershell
    if (-not $OU) {
        Crear-OU -nom $nom -ruta $ruta
    }
    else {
        Write-Host "Ja existeix: $nom"
    }
```
>hem cambiat aixo per aixo:
```powershell
if (-not $OU) {
    try {
        Crear-OU -nom $nom -ruta $ruta
    }
    catch {
        Write-Warning "No s'ha pogut crear la OU $nom"
        continue
    }
else {
    Write-Host "Ja existeix: $nom"
}
}
```
>ara en principi si passa lerror que hem mostrat adalt hauria de saltar aquet i passar al següent sense que surti lerror i peti tot , per aixo ficarem lerror al mitg i mirarem que passa al executar:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
ADVERTENCIA: No s'ha pogut crear la OU ProvaError
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>funciona que salta i no peta el codi pero ara no em diu ja existeix X (el que esta al else ho soluciono i torno a executar.)
>me liat amb els claudators ara ja funciona;
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: MusicCloud
Ja existeix: Usuaris
Ja existeix: Interns
Ja existeix: Externs
Ja existeix: Grups
Ja existeix: Equips
ADVERTENCIA: No s'ha pogut crear la OU ProvaError
Ja existeix: Servidors
Ja existeix: Comptes_de_servei
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ja torna a funcionar.
>la ultima prova es afeguir 3 errors al csv(afegint una ou que no existeix, una amb una ruta incorrecta i una altra dins de un grup) i si executo i es idampotent estaria acabat aquet.
```powershell
Prova1;OU=MusicCloud,DC=musiccloud,DC=local
Prova2;OU=NoExisteix,DC=musiccloud,DC=local
Prova3;CN=GRP_Direccio,OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
```
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: MusicCloud
Ja existeix: Usuaris
Ja existeix: Interns
Ja existeix: Externs
Ja existeix: Grups
Ja existeix: Equips
Ja existeix: Servidors
Ja existeix: Comptes_de_servei
ADVERTENCIA: No s'ha pogut crear la OU Prova3
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"
Ja existeix: MusicCloud
Ja existeix: Usuaris
Ja existeix: Interns
Ja existeix: Externs
Ja existeix: Grups
Ja existeix: Equips
Ja existeix: Servidors
Ja existeix: Comptes_de_servei
Ja existeix: Prova1
ADVERTENCIA: No s'ha pogut crear la OU Prova3
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> > 
```
>aqui es veu que es idampotent amb diferents tipus de coses invalides basicament la prova 1 la primera la creat la 2a diu que ja existeix, la prova 2  es salta els els 2 casos per ruta inexistent i la 3 diu que no sa pogut crear ens els 2 casos 
>la ultima comprovacio es directament al server i aqui es veu que es tal cual hem dit que ha passat i ha mostrat lescript.
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Get-ADOrganizationalUnit -Filter * | Format-Table Name,DistinguishedName                             

Name               DistinguishedName
----               -----------------
Domain Controllers OU=Domain Controllers,DC=musiccloud,DC=local
MusicCloud         OU=MusicCloud,DC=musiccloud,DC=local
Usuaris            OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local
Equips             OU=Equips,OU=MusicCloud,DC=musiccloud,DC=local
Grups              OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
Interns            OU=Interns,OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local
Externs            OU=Externs,OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local
Servidors          OU=Servidors,OU=MusicCloud,DC=musiccloud,DC=local
Comptes_de_servei  OU=Comptes_de_servei,OU=MusicCloud,DC=musiccloud,DC=local
Prova1             OU=Prova1,OU=MusicCloud,DC=musiccloud,DC=local

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```

