
#!/bin/bash

# Guessing Game Project

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

function check_guess {
    if [[ $1 -lt $total_files ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $1 -gt $total_files ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed correctly!"
        return 0
    fi
    return 1
}

total_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

correct=false

while [[ $correct == false ]]
do
    read -p "Enter your guess: " guess

    if [[ $guess =~ ^[0-9]+$ ]]
    then
        if check_guess "$guess"
        then
            correct=true
        fi
    else
        echo "Please enter a valid positive number."
    fi
done

echo "Thank you for playing!"
