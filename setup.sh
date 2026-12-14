#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
sudo userdel rpatel
sudo rm -rf /home/rpatel
sudo useradd -m rpatel
sudo userdel atanaka
sudo rm -rf /home/atanaka
sudo useradd -m atanaka
sudo userdel alee
sudo rm -rf /home/alee
sudo useradd -m alee

echo "Successfully created users"

sudo mkdir /home/rpatel/homework
sudo mkdir /home/rpatel/projects
sudo mkdir /home/atanaka/homework
sudo mkdir /home/atanaka/projects
sudo mkdir /home/alee/homework
sudo mkdir /home/alee/projects

sudo touch /home/rpatel/homework/homework1
sudo sh -c echo "my answers" > /home/rpatel/homework/homework1
sudo ln /home/rpatel/homework/homework1 /home/atanaka/homework/homework1
sudo ln -sf /home/rpatel/homework/Homework1 /home/alee/homework/homework1

echo ¨Printing Homework1¨
sudo cat /home/rpatel/homework/Homework 1
sudo cat /home/atanaka/homework/Homework 1
sudo cat /home/alee/homework/Homework 1