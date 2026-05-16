#!/bin/bash

echo " ----------------------------"
echo "|       Task Scheduler       |"
echo " ____________________________"

echo""

cond=true
while $cond
do
	echo ""
	echo "OPTION:"
	echo "1. Display all the scheduled tasks"
	echo "2. Add new task to schedule"
	echo "3. Remove an scheduled tasks"
	echo "4. Exit"
	read input

	echo ""
		
	if [ $input -eq 1 ]
	then
		crontab -l | nl
	elif [ $input -eq 2 ]
	then
		echo "--Rules to schedule task
		minute(0-59)
		hour(0-23)
		dayOfMonth(1-31)
		month(1-12)
		dayOfWeek(0-7)(0 & 7 = Sunday)"
		echo ""
		
		read -p "Enter the minute: " temp
		if [[ -n "$temp" ]] && (( temp>=0 && temp<=59))
		then
			minute=$temp
		else
			minute="*"
		fi

		echo ""

		read -p "Enter the hour: " temp
                if [[ -n "$temp" ]] && (( temp>=0 && temp<=23))
                then
                        hour=$temp
                else
                        hour="*"
                fi

                echo ""

		read -p "Enter the day of month: " temp
                if [[ -n "$temp" ]] && (( temp>=1 && temp<=31))
                then
                        dayOfMonth=$temp
                else
                        dayOfMonth="*"
                fi

                echo ""

		read -p "Enter the month: " temp
                if [[ -n "$temp" ]] && (( temp>=1 && temp<=12))
                then
                        month=$temp
                else
                        month="*"
                fi

                echo ""

		read -p "Enter the day of week: " temp
                if [[ -n "$temp" ]] && (( temp>=0 && temp<=7))
                then
                        dayOfWeek=$temp
                else
                        dayOfWeek="*"
                fi

                echo ""

		read -p "Enter the command you want to run: " command
		
		echo ""
		
		(crontab -l 2>/dev/null; echo "$minute $hour $dayOfMonth $month $dayOfWeek $command") | crontab -
	elif [ $input -eq 3 ]
	then
		read -p "Enter the line no. of the task you want to delete: " lineNo
		crontab -l | sed "${lineNo}d" | crontab -
	else
		echo "Exiting..."
		cond=false
	fi
done

echo " ----------------------------"
echo "|            Done            |"
echo " ____________________________"

