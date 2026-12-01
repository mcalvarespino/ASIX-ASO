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
> ara instalem git...

