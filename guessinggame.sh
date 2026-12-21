
#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Main function
main() {
    local total_files
    local guess

    total_files=$(count_files)

    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while true
    do
        read -r -p "Enter your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
            continue
        fi

        guess=$((10#$guess))

        if (( guess < total_files )); then
            echo "Your guess is too low. Try again!"
        elif (( guess > total_files )); then
            echo "Your guess is too high. Try again!"
        else
            echo "Congratulations! You guessed correctly!"
            break
        fi
    done
}

main
