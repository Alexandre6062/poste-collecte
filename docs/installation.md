# Mise en service du poste de collecte

De la carte SD vierge jusqu'au script qui fonctionne.


## 1. Préparer la carte SD

1. Installer **Raspberry Pi Imager** sur l'ordinateur.
2. Choisir le modèle 
3. Cliquer sur « Modifier les réglages ».
4. Renseigner le nom d'hôte, l'utilisateur et le mot de passe.
5. Activer le **SSH**.
6. Écrire la carte.
7. Mettre la carte dans le Raspberry Pi.
8. Brancher le câble réseau, puis l'alimentation.

## 2. Se connecter

ssh UTILISATEUR@ADRESSE_IP
L'adresse IP est dans reseau.md.

## 3. Connexion SSH par clé

Sur le terminal 

ssh-keygen -t ed25519
ssh-copy-id AlexandreCaron@ADRESSE_IP

Tester : `ssh alexandrecaron@ADRESSE_IP` ne doit plus demander de mot de passe.

## 4. Installer le script

Sur l'ordinateur, dans le dépôt :

scp scripts/etat_systeme.sh alexandrecaron@ADRESSE_IP:~/
ssh alexandrecaron@ADRESSE_IP
mkdir rapports
chmod +x etat_systeme.sh


## 5. Tester

Sur le Raspberry Pi :


./etat_systeme.sh rapports
ls rapports

Le chemin du rapport s'affiche. Le fichier `etat_...txt` est dans le dossier.

## 6. Récupérer le rapport

Taper `exit`, puis sur l'ordinateur :


scp alexandrecaron@ADRESSE_IP:~/rapports/etat_*.txt .
cat etat_*.txt

