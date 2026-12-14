#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t -A --field-separator=, --record-separator=\n -c"

SERVICES_OFFERED=$($PSQL "SELECT service_id, name FROM services") 

MAIN_MENU(){
  echo -e $SERVICES_OFFERED | while IFS="," read ID NAME
  do
    echo "$ID) $NAME"
  done
  echo -e "\nPlease select a service above by number:"

  read SERVICE_ID_SELECTED

  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")
  if [[ -z $SERVICE_NAME ]]
  then
    MAIN_MENU
  else
   echo -e "\nEnter your phone number:"
   read CUSTOMER_PHONE
   
   CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
   if [[ -z $CUSTOMER_NAME ]]
   then
    echo -e "\nEnter your name:"
    read CUSTOMER_NAME
    INSERT_RESULT=$($PSQL "INSERT INTO customers (phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME');")
   fi
   echo -e "\nEnter a time:"
   read SERVICE_TIME

   CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
   INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments (customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME');")
   
   echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
  fi
}

MAIN_MENU
