# poste-collecte

Ce projet est un petit script qui récupère les informations de base d'un ordinateur Linux ou d'un Raspberry Pi et les enregistre dans un fichier texte.

## Contenu du dépôt

- README.md : la page qui explique le projet.
- scripts/etat_systeme.sh : le script qui récupère les informations du système et du réseau.
- docs/installation.md : la fiche qui explique comment installer le projet.
- docs/reseau.md : la fiche qui explique le réseau utilisé.

## Procédure d'installation

Pour installer le projet, il faut créer un dossier sur le Raspberry Pi, télécharger le dépôt avec GitHub, puis autoriser l'exécution du script.

```bash
git clone git@github.com:Alexandre6062/poste-collecte.git
cd poste-collecte
chmod +x scripts/etat_systeme.sh
```

## Exemple d'utilisation

```bash
./scripts/etat_systeme.sh ~/rapports
```

## Nom

ALEXANDRE CARON


