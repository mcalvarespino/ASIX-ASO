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

