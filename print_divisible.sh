#!/bin/bash 

#Purpose: print number divisible by 3 or 5 and not 15
#Author: vishal
#Date: 10-11-2025

#error handlers
set -e
set -o pipefail

#main logic

for i in {1..100};
do 
	if (( ( i % 3 == 0  || i % 5 == 0 )  && i % 15 !=0 )); then
	   echo " $i" > out.txt 
        fi
done

