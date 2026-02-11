#! /bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"
echo -e "\n~~~~~ MY SALON ~~~~~"
echo -e "\nWelcome to My Salon, how can I help you?"

SERVICE_ID_SELECTED() {
  if [[ $1 ]] 
  then
    echo -e  "\n$1"
  fi
echo -e "\n1) cut\n2) trim\n3) color"
read SERVICE_ID_SELECTED
case $SERVICE_ID_SELECTED in
  1) CUT ;;
  2) TRIM ;;
  3) COLOR ;;
  *) SERVICE_ID_SELECTED "I could not find that service. What would you like today?"
esac
}

ADD_NEW_CUSTOMER() {
  echo -e "\nI don't have a record for that phone number, what's your name?"
  read CUSTOMER_NAME
  #  insert new customer
  INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME','$CUSTOMER_PHONE')")
}

INSERT_BOOKING() {
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  # get service time
  echo -e "\nWhat time would you like your $1, $CUSTOMER_NAME?"
  read SERVICE_TIME
  # insert appointment
  INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(time, customer_id, service_id) 
  VALUES('$SERVICE_TIME', $CUSTOMER_ID, $SERVICE_ID_SELECTED)")
  if [[ $INSERT_APPOINTMENT_RESULT == "INSERT 0 1" ]]
  then
    echo -e "\nI have put you down for a $1 at $SERVICE_TIME, $CUSTOMER_NAME."
  fi
}

CUT() {
  echo -e "\nWhat's your phone number?" 
  read CUSTOMER_PHONE
  # get customer info
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  # if not found
  if [[ -z $CUSTOMER_NAME ]] 
  then
    ADD_NEW_CUSTOMER 
  fi
  # get a customer id
  INSERT_BOOKING "cut"
}

TRIM() {
  echo -e "\nWhat's your phone number?" 
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_NAME ]] 
  then
    ADD_NEW_CUSTOMER 
  fi
  INSERT_BOOKING "trim"
}

COLOR() {
  echo -e "\nWhat's your phone number?" 
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_NAME ]] 
  then
    ADD_NEW_CUSTOMER 
  fi
  INSERT_BOOKING "color"
}


SERVICE_ID_SELECTED