#!/bin/bash

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

PSQL="psql --username=freecodecamp --dbname=periodic_table -t -c "

if [[ ! $1 =~ ^[0-9]+$ ]]
then
  if [[ ${#1} -gt 2 ]] 
  then
    # String agrument has length > 2
    read -r NUM BAR SYM BAR NAME <<< $($PSQL "SELECT atomic_number, symbol, name FROM elements WHERE name = '$1'")
  else
    # String argument has length <= 2
    read -r NUM BAR SYM BAR NAME <<< $($PSQL "SELECT atomic_number, symbol, name FROM elements WHERE symbol = '$1'")
  fi
else
  # Number argument entered
  read -r NUM BAR SYM BAR NAME <<< $($PSQL "SELECT atomic_number, symbol, name FROM elements WHERE atomic_number=$1")
fi

if [[ -z $NAME ]]
then
  echo "I could not find that element in the database."
  exit 0
fi

read -r TYPE BAR MASS BAR MELT_PT BAR BOIL_PT <<< $($PSQL "SELECT type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties LEFT JOIN types using(type_id) WHERE atomic_number=$NUM")

echo "The element with atomic number $NUM is $NAME ($SYM). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT_PT celsius and a boiling point of $BOIL_PT celsius."
