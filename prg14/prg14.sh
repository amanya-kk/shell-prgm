#!/bin/bash

echo "Enter the number of terms:"
read n

a=0
b=1

echo "Fibonacci Series:"

for (( i=1; i<=n; i++ ))
do
  echo -n "$a "
  sum=$((a + b))
  a=$b
  b=$sum
done

echo

