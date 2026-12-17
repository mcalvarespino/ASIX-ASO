>el plantejament per fer aquest seria el mateix que el de ous pero adaptant-loi per grups,primer faria la prova de que puc lleguir dades be i com a mi minteressa i despres adaptaria el bucle de grups per que passi per cada fila del fitxer la importacio i tal seria el mateix, i fa lo mateix si ja existeix ho dius sino ho creas i comprovem que la ruta existeixi previament avans de entrar al bucle per que no dongui error de aquest tipus.

>la primera prova seria veure si es llegueix el fitxer ficantlo com a paramerre i abaix importantlo i mostrantlo:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions i fitxers.ps1"

Nom                  Ruta
---                  ----
GRP_Direccio         OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_Administracio    OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_SuportTecnic     OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_ProduccioMusical OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_Informatica      OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_Administradors   OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_CapAdministracio OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_CapSuportTecnic  OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_CapProdMusical   OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local
GRP_CapInformatica   OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que de moment va be.
>la segona proba despres de fer el bucle que recorregui el fitxer agafant els valors nom i ruta i mostrantlos a cada volta com es podra veure al ps1 al executarlo funciona com vam fer amb ous(crec que tambe vaig documentar aquesta prova inicial simple)
> se ma oblidat enganxar la sortida aixi que passarem a la següent prova.
```
```
>ara el que fem es amb el bucle creat i cridant ala funcio buscar grup per cada volta agafant els valors del csv mirar si existeix el grup i depenent si si o si no dir existeix o no 
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions i fitxers.ps1"
No s'ha trobat: GRP_Direccio                                                                                            
No s'ha trobat: GRP_Administracio
No s'ha trobat: GRP_SuportTecnic
No s'ha trobat: GRP_ProduccioMusical
No s'ha trobat: GRP_Informatica
No s'ha trobat: GRP_Administradors
No s'ha trobat: GRP_CapAdministracio
No s'ha trobat: GRP_CapSuportTecnic
No s'ha trobat: GRP_CapProdMusical
No s'ha trobat: GRP_CapInformatica
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que funciona de manera correcte ara ficarem la funcio de crear el grup i provem si funciona.
```
```
>ara hem afeguit la funcio crear gru i executem 2 cops el script la primera no hauria de sortir res i la segona vegada hauria de dir que tots existeixen:
```powershell

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions i fitxers.ps1"
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions i fitxers.ps1"
Ja existeix: GRP_Direccio
Ja existeix: GRP_Administracio
Ja existeix: GRP_SuportTecnic
Ja existeix: GRP_ProduccioMusical
Ja existeix: GRP_Informatica
Ja existeix: GRP_Administradors
Ja existeix: GRP_CapAdministracio
Ja existeix: GRP_CapSuportTecnic
Ja existeix: GRP_CapProdMusical
Ja existeix: GRP_CapInformatica
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>ha funcionat correctament , ara passarem a  comprovar els grups si san creat retalment encara que enteoria si pero comprovem igual.
```powershell
----
Prova
GRP_Direccio
GRP_Administracio
GRP_SuportTecnic
GRP_ProduccioMusical
GRP_Informatica
GRP_Administradors
GRP_CapAdministracio
GRP_CapSuportTecnic
GRP_CapProdMusical
GRP_CapInformatica

PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que realment san creat els grups.
>ara comprovem si la comprovacio de OU per saltar o continuar a la creacio de gruo funciona;
>he afeguit aixo: "GRP_CapInformatica;OU=GGrups,OU=MusicCloud,DC=musiccloud,DC=local" si ti fixes fica Grup amb 2 G i al script hem ficat aixo:
```powershell
    catch {
        Write-Host "el grup $nom sa saltat per no existeincia de la ruta $ruta"
        continue
    }

```
>ara tornem a executar i mirem que pasa:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> & ".\grups amb funcions i fitxers.ps1"
Ja existeix: GRP_Direccio
Ja existeix: GRP_Administracio
Ja existeix: GRP_SuportTecnic
Ja existeix: GRP_ProduccioMusical
Ja existeix: GRP_Informatica
Ja existeix: GRP_Administradors
Ja existeix: GRP_CapAdministracio
Ja existeix: GRP_CapSuportTecnic
Ja existeix: GRP_CapProdMusical
el grup GRP_CapInformatica sa saltat per no existeincia de la ruta OU=GGrups,OU=MusicCloud,DC=musiccloud,DC=local
Ja existeix: GRP_CapInformatica
PS C:\Users\Administrador\git\ASIX-ASO\proejcte empresa Music Cloud\implementació\scripts> 
```
>aqui es veu que es salta ara treiem aixo i ja tindriem el script acabat.
