#!/usr/bin/env bash
# guessinggame.sh — ask the user to guess how many files are in the current directory

# Return the number of regular files in the current directory (not counting directories)
count_files() {
  find . -maxdepth 1 -type f | wc -l
}

# Ask once and read input
ask_guess() {
  echo -n "Enter your guess: "
  read guess
}

echo "Welcome to the Guessing Game!"
echo "How many regular files are in the current directory?"

correct=$(count_files)

while true; do
  ask_guess

  # Validate: must be a non-negative integer
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a non-negative integer."
    continue
  fi

  if (( guess < correct )); then
    echo "Too low! Try again."
  elif (( guess > correct )); then
    echo "Too high! Try again."
  else
    echo "🎉 Congratulations! You guessed it right."
    echo "There are exactly $correct regular files here."
    break
  fi
done
