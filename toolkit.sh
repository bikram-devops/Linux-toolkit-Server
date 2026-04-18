#!/bin/bash

LOGFILE="toolkit.log"

while true
do
clear
echo "=============================="
echo " Linux Automation Toolkit "
echo "=============================="
echo "1. Add User"
echo "2. Delete User"
echo "3. Create Group"
echo "4. Backup Directory"
echo "5. View Logs"
echo "6. Exit"
echo "Choose Option:"
read choice

case $choice in

1)
read -p "Enter Username: " username
sudo useradd $username
echo "$(date) User $username created" >> $LOGFILE
read -p "Press Enter..."
;;

2)
read -p "Enter Username: " username
sudo userdel -r $username
echo "$(date) User $username deleted" >> $LOGFILE
read -p "Press Enter..."
;;

3)
read -p "Enter Group Name: " groupname
sudo groupadd $groupname
echo "$(date) Group $groupname created" >> $LOGFILE
read -p "Press Enter..."
;;

4)
read -p "Enter Directory Path: " dir
backup="backup_$(date +%F_%H-%M-%S).tar.gz"
tar -czvf $backup $dir
echo "$(date) Backup created for $dir" >> $LOGFILE
read -p "Press Enter..."
;;

5)
cat $LOGFILE
read -p "Press Enter..."
;;

6)
exit
;;

*)
echo "Invalid Choice"
sleep 2
;;

esac
done
