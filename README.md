# PowerShell – Disk Space Monitoring

## Présentation

Ce projet consiste à développer un script PowerShell permettant de surveiller l'espace disque disponible sur un serveur Windows.

L'objectif est de faciliter le suivi de la capacité de stockage, d'identifier les volumes présentant un risque de saturation et de produire un rapport exploitable.

## Fonctionnalités

- Récupération de la capacité totale des volumes.
- Calcul de l'espace utilisé et disponible.
- Calcul du taux d'occupation en pourcentage.
- Identification des volumes dépassant un seuil d'alerte.
- Génération d'un rapport de stockage.

## Prérequis et configuration WMI

### Environnement requis

- Système d'exploitation : Windows Server.
- PowerShell compatible avec `Get-WmiObject`.
- Accès réseau entre la machine exécutant le script et les serveurs distants.
- Droits suffisants pour interroger les informations système des serveurs distants.

### Configuration WMI à distance

Le script utilise la classe WMI `Win32_LogicalDisk` afin de récupérer les informations relatives aux volumes de stockage locaux fixes des serveurs distants.

Les requêtes sont effectuées à l'aide de la commande :

```powershell
Get-WmiObject -Class Win32_LogicalDisk -ComputerName SERVEUR -Filter "DriveType=3"
```

Pour permettre ces requêtes à distance, les conditions suivantes doivent être réunies :

- Le service Windows Management Instrumentation (WMI) doit être opérationnel sur les serveurs cibles.
- Les communications WMI à distance doivent être autorisées par le pare-feu Windows.
- Les règles de pare-feu nécessaires à WMI doivent être activées sur les serveurs distants.
- Le compte utilisé pour exécuter le script doit disposer des autorisations nécessaires pour accéder aux espaces de noms WMI distants.
- La résolution DNS des noms des serveurs doit fonctionner si ceux-ci sont renseignés sous forme de noms d'hôtes.

### Informations réseau

Les requêtes WMI à distance utilisent notamment :

- **TCP 135** : RPC Endpoint Mapper.
- **Ports RPC dynamiques** : nécessaires à l'établissement des communications RPC/DCOM.

Les règles de pare-feu doivent être adaptées à l'environnement et aux politiques de sécurité de l'infrastructure.

### Filtrage des volumes

Le filtre `DriveType=3` permet de sélectionner uniquement les disques locaux fixes.

Les lecteurs réseau et les lecteurs amovibles ne sont donc pas inclus dans le rapport.

## Utilisation

1. Télécharger le script `Get-DiskSpaceReport.ps1`.
2. Ouvrir PowerShell.
3. Exécuter le script :

```powershell
.\Get-DiskSpaceReport.ps1
```

## Objectif pédagogique

Ce projet personnel vise à mettre en pratique l'administration des systèmes Windows, l'automatisation PowerShell et la surveillance des ressources de stockage dans le cadre de mon parcours TSSR.

## Améliorations envisagées

- Export automatique des rapports au format CSV ou HTML.
- Personnalisation des seuils d'alerte.
- Possibilité de surveiller plusieurs serveurs à distance.
