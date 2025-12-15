#!/bin/bash

# ======== CONFIGURATION =========
GROUP="$1"
USER_FILE="users.txt"
LOG_FILE="create_users.log"
MAX_DISK_MB=$((15 * 1024)) # 15 Go en Mo
TOTAL_RAM=$(free -m | awk '/^Mem:/{print $2}')
MAX_RAM=$((TOTAL_RAM / 5)) # 20% de RAM

echo "------- EXECUTION $(date) -------" >> "$LOG_FILE"


# ======== CREER LE GROUPE =========
groupadd "$GROUP" 2>/dev/null
echo "[OK] Groupe $GROUP ajouté" | tee -a "$LOG_FILE"

# ======== CONFIGURER SUDO pour empêcher su =========
echo "auth required pam_wheel.so group=$GROUP" >> /etc/pam.d/su
echo "[OK] Interdiction de su configurée" | tee -a "$LOG_FILE"

# ======== TRAITER LE FICHIER UTILISATEURS =========
while IFS=';' read -r user pass name phone email shell
do
    echo "Création de $user ..." | tee -a "$LOG_FILE"

    # Vérifier si le shell existe, sinon installer
    if [ ! -f "$shell" ]; then
        echo "[WARN] Shell $shell introuvable, tentative d'installation..." | tee -a "$LOG_FILE"
        
        apt install -y "$shell" 2>>"$LOG_FILE"
        
        if [ $? -ne 0 ]; then
            echo "[FAIL] Installation échouée — utilisation de /bin/bash" | tee -a "$LOG_FILE"
            shell="/bin/bash"
        fi
    fi

    # Création de l’utilisateur
    useradd -m -s "$shell" -c "$name,$phone,$email" "$user"
    echo "[OK] Utilisateur $user créé" | tee -a "$LOG_FILE"

    # Mot de passe hashé SHA-512
    HASH=$(echo "$pass" | openssl passwd -6 -stdin)
    echo "$user:$HASH" | chpasswd -e
    echo "[OK] Mot de passe défini" | tee -a "$LOG_FILE"

    # Forcer changement de mot de passe
    passwd -e "$user"
    echo "[OK] Changement de mot de passe forcé" | tee -a "$LOG_FILE"

    # Ajouter au groupe principal
    usermod -aG "$GROUP" "$user"
    usermod -aG sudo "$user"
    echo "[OK] Ajout aux groupes: $GROUP + sudo" | tee -a "$LOG_FILE"

    # Message de bienvenue
    echo "Bienvenue $name — votre compte a été créé !" > /home/$user/WELCOME.txt
    echo "cat ~/WELCOME.txt" >> /home/$user/.bashrc
    echo "[OK] Message de bienvenue configuré" | tee -a "$LOG_FILE"

    # Limite disque
    setquota -u "$user" $MAX_DISK_MB $MAX_DISK_MB 0 0 /home
    echo "[OK] Quota disque 15Go appliqué" | tee -a "$LOG_FILE"

    # Limite RAM par utilisateur
    mkdir -p /sys/fs/cgroup/memory/$user
    echo "${MAX_RAM}M" > /sys/fs/cgroup/memory/$user/memory.limit_in_bytes
    echo "[OK] Limite RAM 20% appliquée" | tee -a "$LOG_FILE"

done < "$USER_FILE"

echo "----- FIN EXECUTION $(date) -----" >> "$LOG_FILE"
echo "Script terminé."
