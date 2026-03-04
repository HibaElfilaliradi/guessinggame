#!/usr/bin/env bash


count_files() {
    ls -1 | wc -l
}


correct_answer=$(count_files)

echo "Guess how many files are in the current directory."


guess=0


while [[ $guess -ne $correct_answer ]]
do
    echo "Enter your guess:"
    read guess

    if [[ $guess -lt $correct_answer ]]
    then
        echo "Too low!"
    elif [[ $guess -gt $correct_answer ]]
    then
        echo "Too high!"
    else
        echo "Congratulations! You guessed correctly!"
    fi
done
