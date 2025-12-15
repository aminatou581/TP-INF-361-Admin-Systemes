1- Description

Cette partie montre comment utiliser Terraform pour déployer automatiquement un serveur et exécuter le playbook Ansible qui créera les utilisateurs.

2- Contenu

main.tf

variables.tf

3- Utilisation

Initialiser Terraform :

terraform init


Afficher le plan :

terraform plan


Appliquer :

terraform apply

4-  Fonctionnement

Terraform crée un VPS Linux

Terraform installe Ansible sur le VPS (si nécessaire)

Terraform exécute le playbook via SSH

Les utilisateurs sont créés automatiquement

5- Variables à définir

Dans variables.tf :

région

AMI

nom du keypair

type machine

chemin vers clé SSH
