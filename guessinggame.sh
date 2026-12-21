#!/usr/bin/env bash

get_file_count() {
    local count=$(ls -1 | wc -l)
    echo $count
}

check_guess() {
    local guess=$1
    local target=$2
    if [[ $guess -lt $target ]]; then
        echo "Your guess is too low."
        return 1
    elif [[ $guess -gt $target ]]; then
        echo "Your guess is too high."
        return 1
    else
        echo "Congratulations! You guessed the correct number of files: $target"
        return 0
    fi
}

play_game() {
    local target=$(get_file_count)
    local guess=0
    while true; do
        read -p "How many files are in the current directory? " guess
        if check_guess "$guess" "$target"; then
            break
        fi
    done
}

play_game
