
#!/usr/bin/env bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the number of files
correct=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initialize the guess variable
guess=0

# Continue until the correct answer
while [[ $guess -ne $correct ]]
do
    read -p "Enter your guess: " guess

    if [[ ! $guess =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [[ $guess -lt $correct ]]; then
        echo "Too low! Try again."
    elif [[ $guess -gt $correct ]]; then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
    fi
done
