#!/bin/bash

# Dossier où enregistrer le rapport (par défaut : ici)
dossier="."
if [ -n "$1" ]; then
    dossier="$1"
fi

# Vérifie que le dossier existe et qu'on peut écrire dedans
if [ ! -d "$dossier" ] || [ ! -w "$dossier" ]; then
    echo "Erreur : le dossier '$dossier' n'existe pas ou n'est pas accessible."
    exit 1
fi

# Nom du fichier avec la date et l'heure
date_heure=$(date +%Y%m%d_%H%M%S)
fichier="$dossier/etat_${date_heure}.txt"

# Enregistre les informations dans le fichier
echo "=== SYSTEME ===" > "$fichier"
hostname >> "$fichier"
date >> "$fichier"
uptime >> "$fichier"
free -h >> "$fichier"
df -h / >> "$fichier"

echo "=== RESEAU ===" >> "$fichier"
ip -br a >> "$fichier"
ip r >> "$fichier"

echo "=== PROCESSUS ===" >> "$fichier"
ps aux --sort=-%cpu | head -n 6 >> "$fichier"

echo "Fini ! Fichier créé : $fichier"
