#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

tail -n +2 games.csv | while IFS=',' read -r YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS;
do
  # get team name
  WINNER_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")
  if [[ -z $WINNER_ID_RESULT ]]
  then
    INSERT_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')") 
    WINNER_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")
  fi

  OPPONENT_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT'")
  if [[ -z $OPPONENT_ID_RESULT ]]
  then
    INSERT_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')") 
    OPPONENT_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT';")
  fi
  # # Database Insertion
  GAME_POST_RESULT=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID_RESULT, $OPPONENT_ID_RESULT, $WINNER_GOALS, $OPPONENT_GOALS)")
  
done
