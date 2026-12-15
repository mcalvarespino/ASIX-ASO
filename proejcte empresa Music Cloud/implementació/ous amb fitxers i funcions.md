>Vale el plantejament daqui seria el mateix que el de ous amb funcions pero en cambi que agafi els noms de el parametre que li passem que ho fagui de un fitxer definit adalt primer provarem a crear el fitxer i llistarlo o algo aixi despres limplementem.

>he creat el fitxer i el llisto amb aixo;
```powershell
Import-Csv -Path ".\ous.csv" -Delimiter ";"

```
>ara executem:
```powershell

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions i fitxers.ps1"       
&: El término ".\grups amb funcions i fitxers.ps1" no se reconoce como nombre de un cmdlet, función, archivo de script o programa ejecutable.
Compruebe la ortografía del nombre o, si se incluyó una ruta de acceso, compruebe que la ruta de acceso es correcta e inténtelo de nuevo.
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\ous amb funcions i fitxers.ps1"   

nomOU   ruta
-----   ----
Usuaris OU=MusicCloud,DC=musiccloud,DC=local
Equips  OU=MusicCloud,DC=musiccloud,DC=local
Grups   OU=MusicCloud,DC=musiccloud,DC=local

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ara copiem el anterior de ous i em cambiem per aplicar els fitxers.