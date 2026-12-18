#!/bin/bash

echo -e "Enter your username:"
read USERNAME

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c "

USR=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USR ]]
then
  INSERT_RESULT=$($PSQL "INSERT INTO users (username) VALUES('$USERNAME');")
  USR=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM matches WHERE player_id=$USR")
  BEST_SCORE=$($PSQL "SELECT MIN(guesses) FROM matches WHERE player_id=$USR")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_SCORE guesses."
fi

RANDOM_NUM=$((RANDOM % 1000 + 1))
GUESSES=0

echo -e "\nGuess the secret number between 1 and 1000:"

while true
do
  read GUESS
  
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi
  
  GUESSES=$((GUESSES + 1))
  
  if [[ $GUESS -lt $RANDOM_NUM ]]
  then
    echo "It's higher than that, guess again:"
  elif [[ $GUESS -gt $RANDOM_NUM ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "You guessed it in $GUESSES tries. The secret number was $RANDOM_NUM. Nice job!"
    INSERT_GAME=$($PSQL "INSERT INTO matches (player_id, guesses) VALUES($USR, $GUESSES);")
    break
  fi
done

