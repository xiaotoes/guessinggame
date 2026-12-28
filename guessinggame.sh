#!/usr/bin/env bash
# File: guessinggame.sh

function ask_guess {
  echo "How many files are in the current directory?"
  read guess
}

# Count the number of regular files in the current directory
num_files=$(ls -1 | wc -l)

ask_guess

while [[ $guess -ne $num_files ]]
do
  if [[ ! $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a valid non-negative integer."
  elif [[ $guess -lt $num_files ]]
  then
    echo "Your guess is too low. Try again!"
  else
    echo "Your guess is too high. Try again!"
  fi
  ask_guess
done

echo "Congratulations! You guessed the correct number of files ($num_files)."
