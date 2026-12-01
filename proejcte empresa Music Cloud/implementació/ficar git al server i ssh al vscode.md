>Per fer aixo primer de tot ficarem la comanda per instalar git al server:
```powershell
PS C:\Users\Administrador> Add-DnsServerForwarder -IPAddress 8.8.8.8
ADVERTENCIA: La dirección IP 8.8.8.8 ya está configurada como reenviador en
 el servidor SRV-AD-01.
PS C:\Users\Administrador> Clear-DnsClientCache
PS C:\Users\Administrador> Resolve-DnsName github.com
Resolve-DnsName : github.com : Error de servidor DNS
En línea: 1 Carácter: 1
+ Resolve-DnsName github.com
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ResourceUnavailable: (github.com:String) [Re
   solve-DnsName], Win32Exception
    + FullyQualifiedErrorId : RCODE_SERVER_FAILURE,Microsoft.DnsClient.Com
   mands.ResolveDnsName

PS C:\Users\Administrador>
PS C:\Users\Administrador>
PS C:\Users\Administrador>

```
>aqui es veu que no ha funcionat i que no ens resol github.com aixi que quan ho solucionem continuarem.
```powershell

PS C:\Users\Administrador> # Pregunta directamente al DNS de Google.
PS C:\Users\Administrador> Resolve-DnsName github.com -Server 8.8.8.8 -DnsOnly
Resolve-DnsName : github.com : Se devolvió esta operación porque se agotó
el tiempo de espera
En línea: 1 Carácter: 1
+ Resolve-DnsName github.com -Server 8.8.8.8 -DnsOnly
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : OperationTimeout: (github.com:String) [Resol
   ve-DnsName], Win32Exception
    + FullyQualifiedErrorId : ERROR_TIMEOUT,Microsoft.DnsClient.Commands.R
   esolveDnsName

PS C:\Users\Administrador> # Pregunta al DNS de tu Core.
PS C:\Users\Administrador> Resolve-DnsName github.com -Server 192.168.56.115 -DnsOnly
Resolve-DnsName : github.com : Error de servidor DNS
En línea: 1 Carácter: 1
+ Resolve-DnsName github.com -Server 192.168.56.115 -DnsOnly
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ResourceUnavailable: (github.com:String) [Re
   solve-DnsName], Win32Exception
    + FullyQualifiedErrorId : RCODE_SERVER_FAILURE,Microsoft.DnsClient.Com
   mands.ResolveDnsName

PS C:\Users\Administrador>

```
>aqui veiem que ni amb el dns del server ni amb el de google ens funciona aixi que farem lo següent:
>hem tornat a ficar NAT i amb ipconfig /all hem vist el DNS i al provar-ho ara hem vist qu funciona:
```pwoershell
PS C:\Users\Administrador> netsh interface ipv4 set address name="Ethernet" source=static address=10.0.2.15 mask=255.255.255.0 gateway=10.0.2.2

PS C:\Users\Administrador> netsh interface ipv4 set address name="Ethernet" source=static address=10.0.2.15 mask=255.255.255.0 gateway=10.0.2.2

PS C:\Users\Administrador> Resolve-DnsName github.com -Server 10.0.2.3 -DnsOnly

Name                                           Type   TTL   Section    IPAd
                                                                       dres
                                                                       s
----                                           ----   ---   -------    ----
github.com                                     A      60    Answer     20.2
                                                                       50.1
                                                                       19.6
                                                                       7


```
>farem que el server fagui servir el 10.0.2.3 com a DNS i no el seu propi per poder instalar el git...
```powershell

PS C:\Users\Administrador> netsh interface ipv4 set address name="Ethernet" source=static address=10.0.2.15 mask=255.255.255.0 gateway=10.0.2.2

PS C:\Users\Administrador> netsh interface ipv4 set address name="Ethernet" source=static address=10.0.2.15 mask=255.255.255.0 gateway=10.0.2.2

PS C:\Users\Administrador> Resolve-DnsName github.com -Server 10.0.2.3 -DnsOnly

Name                                           Type   TTL   Section    IPAd
                                                                       dres
                                                                       s
----                                           ----   ---   -------    ----
github.com                                     A      60    Answer     20.2
                                                                       50.1
                                                                       19.6
                                                                       7


PS C:\Users\Administrador> Clear-DnsServerCache -Force
PS C:\Users\Administrador> Clear-DnsClientCache

```
>aqui es veu que ja funciona:
```powershell
PS C:\Users\Administrador> Set-DnsServerForwarder -IPAddress 10.0.2.3
PS C:\Users\Administrador> Get-DnsServerForwarder


UseRootHint        : True
Timeout(s)         : 3
EnableReordering   : True
IPAddress          : 10.0.2.3
ReorderedIPAddress : 10.0.2.3



PS C:\Users\Administrador> Clear-DnsServerCache -Force
PS C:\Users\Administrador> Clear-DnsClientCache
PS C:\Users\Administrador> Resolve-DnsName github.com -Server 192.168.56.115

Name                                           Type   TTL   Section    IPAd
                                                                       dres
                                                                       s
----                                           ----   ---   -------    ----
github.com                                     A      60    Answer     20.2
                                                                       50.1
                                                                       19.6
                                                                       7



PS C:\Users\Administrador>

```
> ara instalem git i es veu que ja  funciona:
```powershell

PS C:\Users\Administrador> Invoke-WebRequest -Uri "https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2/Git-2.56.1.2-64-bit.exe" -                                                                            Escribiendo solicitud web                                                      Escribiendo secuencia de solicitud... (Número de bytes escritos: 49152)


```
>mentres va carregant farem la conexio de ssh vs code al core directe:
>per fer aixo instalarem remote ssh.
>aquet sera el fitxer de config ssh per conectarnos al core:
```txt
Host 192.168.56.115
  HostName 192.168.56.115
  User Administrador
```

>continuem amb el git;
```powershell
PS C:\Users\Administrador> Start-Process -FilePath "C:\Users\Administrador\Git-setup.exe" -ArgumentList "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-" -Wait -WindowStyle Hidden

```
>aqui listalem el que ja hem descarregat.
>aqui comprovem:
```powershell
& "C:\Program Files\Git\cmd\git.exe" --version

```
>la sortida es la següent:
```powershell
PS C:\Users\Administrador>
PS C:\Users\Administrador> & "C:\Program Files\Git\cmd\git.exe" --version
git version 2.56.1.windows.2
PS C:\Users\Administrador>
```
>ara vinculem elcore amb el meu git:
```powershell
PS C:\Users\Administrador> $env:Path = $env:Path + ";C:\Program Files\Git\cmd"
PS C:\Users\Administrador> git config --global user.name "Marcos"
PS C:\Users\Administrador> git config --global user.email "mcalvar.espino@gmail.com"
PS C:\Users\Administrador> New-Item -ItemType Directory -Path C:\Users\Administrador\git -Force


    Directorio: C:\Users\Administrador


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        01/12/2026     16:32                git


PS C:\Users\Administrador> Set-Location C:\Users\Administrador\git
PS C:\Users\Administrador\git> git clone https://github.com/mcalvarespino/ASIX-ASO.git
Cloning into 'ASIX-ASO'...


```
>aqui es veu que hem preparat les dades per clonar el git i ara estem clonant el repo.
>aqui es veu que sa fet correctament:
```powershell
PS C:\Users\Administrador\git> Set-Location .\ASIX-ASO
PS C:\Users\Administrador\git\ASIX-ASO> git status
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
PS C:\Users\Administrador\git\ASIX-ASO>
```
>

>aqui es veu que git no ho reconeix aixi que li fiquem la ruta de git:
```powershell
PS C:\Users\Administrador\git\ASIX-ASO> hostname
SRV-AD-01
PS C:\Users\Administrador\git\ASIX-ASO> git pull
git: El término "git" no se reconoce como nombre de un cmdlet, función, archivo de script o programa ejecutable.
Compruebe la ortografía del nombre o, si se incluyó una ruta de acceso, compruebe que la ruta de acceso es correcta e inténtelo de nuevo.

[General Feedback]
  Los comandos más similares son:
    ➤ gi, gin, It

PS C:\Users\Administrador\git\ASIX-ASO> git status
git: El término "git" no se reconoce como nombre de un cmdlet, función, archivo de script o programa ejecutable.
Compruebe la ortografía del nombre o, si se incluyó una ruta de acceso, compruebe que la ruta de acceso es correcta e inténtelo de nuevo.

[General Feedback]
  Los comandos más similares son:
    ➤ gi, gin, It

PS C:\Users\Administrador\git\ASIX-ASO> 
PS C:\Users\Administrador
\git\ASIX-ASO> $env:Path = $env:Path + ";C:\Program Files\Git\cmd"
PS C:\Users\Administrador\git\ASIX-ASO> git --version
git version 2.56.1.windows.2
PS C:\Users\Administrador\git\ASIX-ASO> git pull
remote: Enumerating objects: 16, done.
remote: Counting objects: 100% (16/16), done.
remote: Compressing objects: 100% (6/6), done.
Unpacking objects:  58% (7/12), 692 bytes | 1024Unpacking objects:  66% (8/12), 692 bytes | 1024Unpacking objects:  75% (9/12), 692 bytes | 1024Unpacking objects:  83% (10/12), 692 bytes | 102
remote: Total 12 (delta 6), reused 11 (delta 5), pack-reused 0 (from 0)
Unpacking objects:  91% (11/12), 692 bytes | 102Unpacking objects: 100% (12/12), 692 bytes | 102Unpacking objects: 100% (12/12), 44.39 KiB | 45.00 KiB/s, done.
From https://github.com/mcalvarespino/ASIX-ASO
   5695179..b8b17e4

```
