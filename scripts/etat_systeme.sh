#!/bin/bash

# Dossier où enregistrer le rapport (par défaut : ici)
dossier="."
if [ -n "$1" ]; then
    dossier="$1"
fi

# Vérifie que le dossier existe et qu'on peut écrire dedans
if [ ! -d "$dossier" ] || [ ! -w "$dossier" ]; then
    echo "Erreur : le dossier '$dossier' n'existe pas ou n'est pas accessible"
    exit 1
fi

# Nom du fichier avec la date et l'heure
date_heure=$(date +%Y%m%d_%H%M%S)
fichier="$dossier/etat_${date_heure}.txt"

# Enregistre les informations système dans le fichier
{
    echo "=== SYSTEME ==="
    hostname
    date
    uptime
    free -h
    df -h /

    echo ""
    echo "=== RESEAU ==="
    ip -br a
    ip r
    if ping -c 1 -W 2 8.8.8.8 >/dev/null 2>&1; then
        echo "Ping 8.8.8.8 : OK"
    else
        echo "Ping 8.8.8.8 : ECHEC"
    fi

    echo ""
    echo "=== PROCESSUS ==="
    ps aux --sort=-%cpu | head -n 6
} > "$fichier"

echo "Fini ! Fichier créé : $fichier"
