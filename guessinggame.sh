#!/usr/bin/env bash
function count_files {
    ls -1 | wc -l
}
function play_game {
    local correct=$(count_files)
    local guess=0
    echo "Devinez le nombre de fichiers dans le repertoire actuel."
    while [ "$guess" -ne "$correct" ]; do
        read -p "Votre estimation : " guess
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Veuillez entrer un nombre valide."
        elif [ "$guess" -lt "$correct" ]; then
            echo "Trop bas ! Essayez encore."
        elif [ "$guess" -gt "$correct" ]; then
            echo "Trop haut ! Essayez encore."
        fi
    done
    echo "Felicitations ! Vous avez trouve : $correct fichiers."
}
play_game