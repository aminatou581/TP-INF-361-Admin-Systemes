Partie 2 : Automatisation avec Ansible

1. Description

Cette partie montre comment utiliser Ansible pour automatiser la création d'utilisateurs Linux avec configuration complète du système et envoi d'emails.

2. Contenu

    playbook.yml - Playbook Ansible principal

    inventory.ini - Configuration des serveurs cibles

    vars/users.yml - Liste des utilisateurs à créer

    run_playbook.sh - Script d'exécution simplifié

3. Utilisation

Configurer l'inventaire :
bash

Tester la connexion :
bash

ansible tp_vm -i inventory.ini -m ping

Exécuter le playbook :
bash

ansible-playbook -i inventory.ini playbook.yml

4. Fonctionnement

    Ansible se connecte au serveur via SSH

    Crée le groupe students-inf-361

    Crée chaque utilisateur avec ses informations

    Configure les mots de passe (hashés SHA-512)

    Force le changement à la première connexion

    Ajoute les utilisateurs au groupe sudo

    Restreint l'usage de la commande su

    Configure les quotas disque (15 Go)

    Définit les limites mémoire (20%)

    Envoie un email de notification à chaque utilisateur

    Crée un message de bienvenue personnalisé

5. Variables à définir

Dans inventory.ini :

    IP du serveur

    Utilisateur SSH

    Chemin vers la clé SSH privée

Dans vars/users.yml :

    Noms d'utilisateurs

    Mots de passe initiaux

    Noms complets

    Numéros de téléphone

    Adresses email

    Shells préférés


