#!/bin/bash
# Script pour exécuter le playbook Ansible

echo " Démarrage du playbook Ansible TP INF 361"
echo "==========================================="

# Vérifier les prérequis
echo "1. Vérification des prérequis..."
if ! command -v ansible &> /dev/null; then
    echo " Ansible n'est pas installé"
    echo "Installez avec: sudo apt install ansible (Ubuntu/Debian)"
    exit 1
fi

if [ ! -f inventory.ini ]; then
    echo "Fichier inventory.ini manquant"
    exit 1
fi

if [ ! -f vars/users.yml ]; then
    echo " Fichier vars/users.yml manquant"
    exit 1
fi

# Vérifier la connexion
echo "2. Test de connexion à la VM..."
ansible tp_vm -i inventory.ini -m ping

if [ $? -ne 0 ]; then
    echo " Échec de connexion à la VM"
    echo "Vérifiez:"
    echo "1. L'IP dans inventory.ini"
    echo "2. La clé SSH (~/.ssh/id_rsa)"
    echo "3. Que la VM est allumée"
    exit 1
fi

# Afficher les informations
echo "3. Informations système..."
ansible tp_vm -i inventory.ini -a "hostname"
ansible tp_vm -i inventory.ini -a "free -h | grep Mem:"
ansible tp_vm -i inventory.ini -a "df -h /home"

# Vérifier la syntaxe
echo "4. Vérification syntaxique..."
ansible-playbook -i inventory.ini playbook.yml --syntax-check

if [ $? -ne 0 ]; then
    echo " Erreur de syntaxe dans le playbook"
    exit 1
fi

# Demander confirmation
echo ""
echo " RÉSUMÉ DE L'OPÉRATION:"
echo "--------------------------"
echo "Hôte: $(grep -v '^\[' inventory.ini | head -1)"
echo "Utilisateurs à créer: $(grep -c "username:" vars/users.yml)"
echo "Groupe: students-inf-361"
echo "Quota disque: 15 Go par utilisateur"
echo "Limite RAM: 20%"
echo ""
read -p " Voulez-vous continuer ? (o/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[OoYy]$ ]]; then
    echo " Opération annulée"
    exit 0
fi

# Exécuter en mode check d'abord
echo "5. Exécution en mode test (dry-run)..."
ansible-playbook -i inventory.ini playbook.yml --check

if [ $? -ne 0 ]; then
    echo "  Des problèmes ont été détectés en mode test"
    read -p " Continuer quand même ? (o/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[OoYy]$ ]]; then
        exit 1
    fi
fi

# Exécuter pour de vrai
echo "6. Exécution réelle du playbook..."
echo "==========================================="
ansible-playbook -i inventory.ini playbook.yml

# Vérifier les résultats
echo "7. Vérification des résultats..."
echo "==========================================="
ansible tp_vm -i inventory.ini -a "getent group students-inf-361"
ansible tp_vm -i inventory.ini -a "grep -E 'etudiant|paul|marie' /etc/passwd | cut -d: -f1,5"

echo ""
echo " PLAYBOOK EXÉCUTÉ AVEC SUCCÈS !"
echo ""
echo " POUR TESTER:"
echo "ssh $(grep username vars/users.yml | head -1 | cut -d'"' -f2)@$(grep -v '^\[' inventory.ini | head -1)"
echo ""
echo "STRUCTURE DES FICHIERS:"
echo "- vars/users.yml : Liste des utilisateurs"
echo "- inventory.ini  : Configuration des hôtes"
echo "- playbook.yml   : Playbook principal"
