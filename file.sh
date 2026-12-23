x="Amaan"
y=88
echo "Hello $x"


echo "Enter your department"
read dept
echo "Ok, you are from department of $dept"


read -p  "Enter your city: " z
echo "So, you are from: $z"



echo "Your shell script name is $0"



echo "You have also entered a few command line arguments."
echo "First argument: $1"
echo "Second argument: $2"
echo "Number of arguments: $#"
echo "All arguments: $@"

echo
echo

echo "Your biodata summarised:"
echo "Your Name: $x"
echo "Your Roll Number: $y"
echo "Your Department: $dept"
echo "Your  City: $z"
echo "Your entered arguments: $@"


