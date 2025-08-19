#!/bin/bash

# Define colors for chatbot simulator
GREEN='\033[0;32m'
NC='\033[0m'

# Welcome message
echo -e "${GREEN}Welcome to the Responsive Chatbot Simulator!${NC}"

# Initialize chatbot state
CHATBOT_STATE="INIT"

# Define chatbot responses
declare -A RESPONSES
RESPONSES["hello"]="Hello! How can I assist you today?"
RESPONSES["help"]="I can help you with a variety of topics. What's on your mind?"
RESPONSES["quit"]="Goodbye! It was nice chatting with you."

# Define chatbot logic
while [ "$CHATBOT_STATE" != "QUIT" ]; do
    echo -e "${GREEN}You:${NC} "
    read USER_INPUT

    # Process user input
    if [[ $USER_INPUT =~ ^hello$ ]]; then
        echo -e "${GREEN}Chatbot:${NC} ${RESPONSES["hello"]}"
    elif [[ $USER_INPUT =~ ^help$ ]]; then
        echo -e "${GREEN}Chatbot:${NC} ${RESPONSES["help"]}"
    elif [[ $USER_INPUT =~ ^quit$ ]]; then
        CHATBOT_STATE="QUIT"
        echo -e "${GREEN}Chatbot:${NC} ${RESPONSES["quit"]}"
    else
        echo -e "${GREEN}Chatbot:${NC} I didn't understand that. Please try again!"
    fi
done