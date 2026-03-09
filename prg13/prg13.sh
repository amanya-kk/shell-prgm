#!/bin/bash

echo "Enter a number:"
read n

rev=0

while [ $n -ne 0 ]
do
  r=$((n % 10))
  rev=$((rev * 10 + r))
  n=$((n / 10))
done

echo "Reversed number is: $rev"

