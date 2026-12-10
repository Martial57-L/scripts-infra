
# Scripts d'administration système Linux

## Présentation

Ce dépôt regroupe mes scripts d'administration système et d'automatisation réalisés dans le cadre de ma formation Administrateur d'Infrastructures Sécurisées (AIS).

L'objectif est de développer mes compétences en scripting Bash, en maintenance Linux et en automatisation des tâches d'administration.

## Environnement technique

- Debian Linux
- Bash
- Git et GitHub
- Nano

## Script de purge des logs

**Fichier :** `bash/purge-logs.sh`

Ce script automatise la suppression des fichiers de logs anciens dans un dossier donné.

### Fonctionnalités

- Gestion des arguments.
- Durée de conservation par défaut de 30 jours.
- Vérification des paramètres.
- Vérification de l'existence du dossier.
- Contrôle des permissions.
- Recherche et comptage des fichiers.
- Suppression des anciens fichiers `.log`.
- Gestion des erreurs et des codes de retour.
- Journalisation horodatée des opérations.
- Idempotence à fichiers et dates inchangés.

### Utilisation

```bash
./bash/purge-logs.sh /tmp/faux-logs 30
```

### Consultation du journal

```bash
cat /tmp/purge-logs.log
```

### Codes de retour

| Code | Signification |
|------|---------------|
| 0 | Exécution réussie |
| 1 | Argument incorrect ou manquant |
| 2 | Dossier introuvable |
| 3 | Erreur de permissions, de recherche ou de suppression |

### Tests réalisés

- Exécution sans argument.
- Saisie d'un nombre de jours invalide.
- Dossier inexistant.
- Permissions insuffisantes.
- Suppression des fichiers anciens.
- Conservation des fichiers récents.
- Gestion des noms de fichiers contenant des espaces.
- Vérification de l'idempotence.
- Vérification de la journalisation.

## Compétences développées

- Administration système Linux.
- Programmation Bash.
- Variables et arguments.
- Structures conditionnelles.
- Fonctions Bash.
- Gestion des permissions Linux.
- Redirections et pipelines.
- Gestion des erreurs.
- Journalisation des opérations.
- Gestion de versions avec Git.
- Publication de projets sur GitHub.

## Sécurité et limites

Ce script a été développé et testé dans un environnement de formation.

La suppression des fichiers est définitive et récursive.

Une adaptation est nécessaire avant toute utilisation en production, notamment concernant la sécurisation du fichier journal, la gestion des erreurs de journalisation et l'ajout d'un mode simulation.

## Auteur

Martial Louiserre

En formation Administrateur d'Infrastructures Sécurisées (AIS).

En recherche de stage en administration systèmes et réseaux.
