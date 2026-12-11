#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

function check_guess {
    if [ "$1" -lt "$number_of_files" ]; then
        echo "Your guess is too low!"
    elif [ "$1" -gt "$number_of_files" ]; then
        echo "Your guess is too high!"
    else
        echo "Congratulations! You guessed correctly!"
        return 0
    fi
    return 1
}

number_of_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    echo -n "Enter your guess: "
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    else
        if check_guess "$guess"; then
            break
        fi
    fi
done

echo "Thank you for playing!"
