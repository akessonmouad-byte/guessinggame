#!/usr/bin/env bash

compter_fichiers() {
    ls -1 | wc -l
}

nombre_reel=$(compter_fichiers)
devine=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [ "$devine" -ne "$nombre_reel" ]; do
    read -r -p "Entrez votre estimation : " devine

    if ! [[ "$devine" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [ "$devine" -lt "$nombre_reel" ]; then
        echo "Votre estimation est trop basse. Essayez encore !"
    elif [ "$devine" -gt "$nombre_reel" ]; then
        echo "Votre estimation est trop haute. Essayez encore !"
    else
        echo "Félicitations ! Vous avez deviné le bon nombre de fichiers ($nombre_reel)."
    fi
done
