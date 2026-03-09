echo "Enter the coefficient of X^2:"
read a
echo "Enter the coefficient of X:"
read b
echo "Enter the constant term:"
read c
if [ "$a" -ne 0 ]
then
d=$(echo "$b*$b - 4*$a*$c" | bc)
if [ "$d" -lt 0 ]
then
x=$(echo "-1 * $d" | bc)
s=$(echo "scale=2; sqrt($x)" | bc -l)
echo "The first root is:"
echo "(-$b + ${s}i) / $(echo "2*$a" | bc)"
echo "The second root is:"
echo "(-$b - ${s}i) / $(echo "2*$a" | bc)"
elif [ "$d" -eq 0 ]
then
res=$(echo "scale=2; -$b / (2*$a)" | bc -l)
echo "The root is: $res"
else
s=$(echo "scale=2; sqrt($d)" | bc -l)
res1=$(echo "scale=2; (-$b + $s) / (2*$a)" | bc -l)
res2=$(echo "scale=2; (-$b - $s) / (2*$a)" | bc -l)
echo "The first root is: $res1"
echo "The second root is: $res2"
fi
else
echo "Coefficient of X^2 cannot be 0."
fi
