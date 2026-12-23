# 1. Conditional statement

echo "Enter a number"
read num

if [ $num -gt 0 ]; then
	echo "num is positive."
elif [ $num -lt o ]; then
	echo "num is negative."
else
	echo "num is o."
fi

# 2. for loop

echo "Numbers from 1 to 5:"

for i in 1 2 3 4 5

do
	echo $i
done

# 3. while loop

echo "Countdown 5 to 1:"

count=5

while [ $count -ge 1 ]
do
    echo $count
    count=$((count - 1))
done

