echo "file checking utility"

while true
do
	echo "enter a filename"
	read file

	if [ "$file" = "exit" ]; then
		echo "exiting program"
		break
	fi

	if [ -e "$file" ]; then
		echo "file or directory exists"

		if [ -f "$file" ]; then
			echo "it is a regular file."
		elif [ -d "$file" ]; then
			echo "it is a directory"
		fi

		if [ -r "$file" ]; then
			echo "readable: yes"
		else
			echo "readable: no"
		fi

		if [ -w "$file" ]; then
			echo "writable: yes"
		else
			echo "writable: no"
		fi

	else
		echo "file or directory does not exist"
	fi
done
