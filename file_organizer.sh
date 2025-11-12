#!/bin/bash
#organize.sh - Organize files by type into directories

echo "===File Organizer==="

#Creating test files"
echo "Creating test files..."
touch document{1..3}.txt
touch data{1..3}.csv
touch photo{1..3}.jpg
touch script{1..3}.sh

#create directries
mkdir -p documents images data scripts

#Count and move files
txt_count=$(ls *.txt 2>/dev/null | wc -l)
csv_count=$(ls *.csv 2>/dev/null | wc -l)
jpg_count=$(ls *.jpg 2>/dev/null | wc -l)
sh_count=$(ls script?.sh 2>/dev/null | wc -l)

echo ""
echo "Found files:"
echo " Text files: $txt_count"
echo " Images: $jpg_count"
echo " CSV files: $csv_count"
echo " Scripts: $sh_count"

#Move files
[ $txt_count -gt 0 ] && mv *.txt documents/
[ $csv_count -gt 0 ] && mv *.csv data/
[ $jpg_count -gt 0 ] && mv *.jpg images/
[ $sh_count -gt 0 ] && mv script?.sh scripts/

echo ""

echo "Files Organized:"
ls -R documents/ images/ data/ scripts/

#cleanup

echo ""
read -p "Remove organized directories? (y/n)" answer
if [ "$answer" = "y" ]; then
   rm -rf documents/ images/ data/ scripts/
   echo "Cleaned up"
fi 
