#!/bin/bash
# ------------------------------------------------------------
# purge-logs.sh
# Objet    : supprimer les fichiers de log de plus de N jours
# Auteur   : Martial Louiserre
# Usage    : ./purge-logs.sh <dossier> [jours]
# Prérequis: droit d'écriture sur le dossier cible
# Retour   : 0 = OK / 1 = usage incorrect / 2 = dossier introuvable
#            3 = droits insuffisants
# ------------------------------------------------------------
set -o pipefail
FICHIER_LOG="/tmp/purge-logs.log"
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$FICHIER_LOG"
}

log "Démarrage du script de purge"
if [ "$#" -lt 1 ]; then
    log "ERREUR : aucun dossier renseigné"
    echo "Usage : $0 <dossier> [jours]" >&2
    echo "Exemple : $0 /tmp/faux-logs 30" >&2
    exit 1
fi

DOSSIER="$1"
JOURS="${2:-30}"

if ! [ "$JOURS" -ge 0 ] 2>/dev/null; then
    echo "Erreur : '$JOURS' n'est pas un nombre de jours valide" >&2
    log "ERREUR : nombre de jours invalide ($JOURS)"
    echo "Usage : $0 <dossier> [jours]" >&2
    exit 1
fi


echo "Purge de $DOSSIER, fichiers de plus de $JOURS jours"
if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : le dossier $DOSSIER est introuvable" >&2
    log "ERREUR : le dossier $DOSSIER est introuvable"
    exit 2
fi

if [ ! -r "$DOSSIER" ] || [ ! -w "$DOSSIER" ] || [ ! -x "$DOSSIER" ]; then
    echo "Erreur : droits insuffisants sur $DOSSIER" >&2
    log "ERREUR : droits insuffisants sur $DOSSIER"
    exit 3
fi
if ! NB=$(find "$DOSSIER" -type f -name "*.log" -mtime +"$JOURS" -printf '.' | wc -c); then
    echo "Erreur : échec de la recherche des fichiers" >&2
    log "ERREUR : échec de la recherche dans $DOSSIER"
    exit 3
fi
if [ "$NB" -eq 0 ]; then
    echo "Aucun fichier à supprimer"
    log "Aucun fichier à supprimer dans $DOSSIER"
    exit 0
fi

echo "$NB fichier(s) à supprimer"
log "$NB fichier(s) à supprimer dans $DOSSIER"

if ! find "$DOSSIER" -type f -name "*.log" -mtime +"$JOURS" -delete; then
    echo "Erreur : échec de la suppression" >&2
    log "ERREUR : échec de la suppression dans $DOSSIER"
    exit 3
fi

echo "Purge terminée avec succès"
log "Purge terminée avec succès dans $DOSSIER"
exit 0
