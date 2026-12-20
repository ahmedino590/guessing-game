#!/usr/bin/env bash

# Fonction pour compter les fichiers dans le repertoire courant
function count_files {
    ls -1 | wc -l
}

# Fonction pour afficher les instructions
function show_instructions {
    echo "=== Jeu de devinette ==="
    echo "Devinez combien de fichiers se trouvent dans le repertoire actuel."
}

# Compter le nombre reel de fichiers
correct_number=$(count_files)

# Afficher les instructions
show_instructions

# Boucle jusqu'a ce que l'utilisateur trouve la bonne reponse
while true; do
    read -p "Votre estimation : " user_guess

    if [[ ! "$user_guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre valide."
    elif [[ "$user_guess" -lt "$correct_number" ]]; then
        echo "Trop bas ! Essayez encore."
    elif [[ "$user_guess" -gt "$correct_number" ]]; then
        echo "Trop haut ! Essayez encore."
    else
        echo "Felicitations ! Vous avez trouve le bon nombre de fichiers ($correct_number)."
        break
    fi
done
