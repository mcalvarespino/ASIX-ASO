>vale en plantejament de aquet seria el següent:
>seria un script que rebi una llista de noms de grups com avans amb ous i una ruta o que tingui una per defecte i a partir daqui comprovem si existeix ruta i si existeix fem un bucle que crei el grup o no si existeix o no i que digui que ja existeix si es el cas seria aprofitar el de avans amb les comandes diferents per a grups i alguna cosa dif suposo.


>La primera prova es executarlo 2 cops i veure que funciona com hauria encara que ja esta provat de lanterior nomes cambian les comandes de creacio de ou per grup:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions.ps1" -nomGrup Prova
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions.ps1" -nomGrup Prova
Ja existeix: Prova
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>i filtrant per veure els grups de PROVA es veu que existeix al script i es veu que sa fet de manera correcte
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> Get-ADGroup -Filter * -SearchBase "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local" | Format-Table 

DistinguishedName                                      GroupCategory GroupScope Name  ObjectClass ObjectGUID
-----------------                                      ------------- ---------- ----  ----------- ----------                          
CN=Prova,OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local      Security     Global Prova group       559b55c0-20eb-4d5d-9dd1-643e2780ad2c

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 

```