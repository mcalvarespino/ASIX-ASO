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
