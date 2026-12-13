#!/bin/bash

student1="Sameh Ghanem"
student2="Habiba Zein"
total=0

echo "========================================"
echo "  Operating Systems Project"
echo "  By: $student1 & $student2"
echo "========================================"

for i in 1 2 3 4 5
do
    total=$((total + i))
done
# Prints a banner and the sum of 1 to 5
echo "Sum of 1 to 5 = $total"
