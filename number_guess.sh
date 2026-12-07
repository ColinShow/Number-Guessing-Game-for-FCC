#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=leaderboard -t --no-align -c"

# Username prompt
echo "Enter your username: "
read USERNAME

# Check for users
if [ -z $($PSQL "SELECT username FROM leaderboard WHERE username = '$USERNAME'") ]
  then
    echo "Welcome, "$USERNAME"! It looks like this is your first time here."
    RESULT=$($PSQL "INSERT INTO leaderboard(username, games_played, high_score) VALUES('$USERNAME', 0, 0)")
    GAMES_PLAYED=0
    HIGH_SCORE=0
  else
    GAMES_PLAYED=$($PSQL "SELECT games_played FROM leaderboard WHERE username = '$USERNAME'")
    HIGH_SCORE=$($PSQL "SELECT high_score FROM leaderboard WHERE username = '$USERNAME'")

    echo "Welcome back, "$USERNAME"! You have played "$GAMES_PLAYED" games, and your best game took "$HIGH_SCORE" guesses."
fi

# Start game
RESULT=$($PSQL "UPDATE leaderboard SET games_played = "$(($GAMES_PLAYED + 1))" WHERE username = '$USERNAME'")
GOAL="$(( RANDOM % 1000 + 1 ))"
SCORE=1

echo $GOAL

# Guess prompt
echo "Guess the secret number between 1 and 1000:"
read GUESS

while [[ ! "$GUESS" =~ ^-?[0-9]+$ ]]
  do
    echo "That is not an integer, guess again:"
    read GUESS
done

while [ $GUESS -ne $GOAL ]
  do
    SCORE="$(( $SCORE + 1 ))"
    if [ $GUESS -gt $GOAL ]
      then
        echo "It's lower than that, guess again:"
        read GUESS

        while [[ ! "$GUESS" =~ ^-?[0-9]+$ ]]
          do
            echo "That is not an integer, guess again:"
            read GUESS
        done 
      else
        echo "It's higher than that, guess again:"
        read GUESS

        while [[ ! "$GUESS" =~ ^-?[0-9]+$ ]]
          do
            echo "That is not an integer, guess again:"
            read GUESS
        done
    fi
done

if [[ $SCORE -gt $HIGH_SCORE ]]
  then
    RESULT=$($PSQL "UPDATE leaderboard SET high_score = "$(($SCORE))" WHERE username = '$USERNAME'")
fi

echo "You guessed it in "$SCORE" tries. The secret number was "$GOAL". Nice job!"