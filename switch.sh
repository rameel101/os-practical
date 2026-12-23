while true
do
	echo "======= MENU ======="
	echo "1. Check a file"
	echo "2. List files"
	echo "3. display current directory"
	echo "4. Exit"

	echo "enter your choice"
	read choice
	
	case "$choice" in
		1)
			echo "Enter filename"
			read file
			if [ -e "$file" ]; then
				echo "file or directory exists"
			else
				echo "file or directory does not exists"
			fi
			;;

		2)
			echo "here are the files:"
			ls -l
			;;
		
		3)
			pwd
			;;

		4) 
			echo "Exiting program..."
			break
			;;
		*)
			echo "	nvalid choice."
			;;
	esac
done
exit 0


