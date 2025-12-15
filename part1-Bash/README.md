                1-Description

Ce composant contient un script Bash permettant de créer automatiquement des utilisateurs Linux à partir d’un fichier users.txt.
Il gère la configuration du shell, le mot de passe initial, le message de bienvenue, les quotas, la mémoire et la journalisation.

                2-Contenu

create_users.sh — script principal

users.txt — liste des utilisateurs à ajouter

		3-Format du fichier users.txt

username;default_password;full_name;phone;email;shell


Exemple :

alice;pass123;Alice NANA;699112233;alice@gmail.com;/bin/bash

		4-Exécution du script

Rendre le script exécutable :

chmod +x create_users.sh


Lancer :

sudo ./create_users.sh students-inf-361

		5-Exigences & Fonctionnalités

Création du groupe d’étudiants

Création des utilisateurs

Stockage des informations GECOS

Mot de passe hashé SHA-512

Expiration forcée du mot de passe

Ajout au groupe sudo

Interdiction de la commande su

Message de bienvenue

Limite disque = 15Go

Limite RAM = 20%

Fichier log complet : create_users.log

		6-Vérifier création d’un utilisateur
id alice

