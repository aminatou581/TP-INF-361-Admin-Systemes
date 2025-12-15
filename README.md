1- Projet : Automatisation création utilisateurs Linux

Université de Yaoundé I — INF361 — Administration systèmes et réseaux

2- Objectif

Automatiser la création de comptes utilisateurs Linux à grande échelle via :

script Bash

playbook Ansible

Terraform (Infrastructure as Code)

3- Structure du projet
/TP-INF361/
 ├── Part1-Bash/
 │    ├── create_users.sh
 │    ├── users.txt
 │    └── README.md
 │
 ├── Part2-Ansible/
 │    ├── playbook.yml
      |__run_playbook.sh
      |
 │    ├── users.yml
 │    ├── inventory.ini
 │    └── README.md
 │
 ├── Part3-Terraform/
 │    ├── main.tf
 │    ├── variables.tf
 │    └── README.md
 │
 └── README.md (global)

4- Workflow global

a- Création d’un serveur avec Terraform
b- Exécution du playbook Ansible sur le serveur
c- Création et configuration automatique des comptes
d- Envoi d’emails aux utilisateurs
e- Sécurisation SSH et ressources système

5- Compétences couvertes

* Script Linux Bash
* Gestion des utilisateurs et groupes
* Hashing mot de passe SHA-512
* Permissions et sécurité SSH
* Ansible
* Terraform
* Automatisation avancée DevOps
