#!/bin/bash 
#validat.sh - Validate files with multiple checks

echo "=== File Validator ===="
echo ""

#Get filename
read -p "Enter filename: " file

#check existance
if [[ ! -e $file ]]; then
   echo " File does not exist"
   exit 1
fi
echo "File exists"


#check type
if [[ -f "$file" ]]; then
   echo "Regular file"
elif [[ -d "$file" ]]; then
   echo "! Directory (not a file)"
   exit 1
else 
   echo "! Special file type"
fi


#check permissions
echo ""
echo "Permissions:"
[[ -r "$file" ]] && echo " Readable" || echo "Not readable"
[[ -w "$file" ]] && echo " Writable" || echo "Not writable"
[[ -x "$file" ]] && echo " Executable" || echo "Not executable"

#check if empty
if [[ -s "$file" ]]; then
   size=$(wc -c < "$file")
   echo "File has content ($size bytes)"
else
   echo "! File is empty"
fi


 # Check extension
 echo ""
 if [[ "$file" == *.txt ]]; then
 echo "Text file detected"
 lines=$(wc-l < "$file")
 echo "Lines: $lines"
 elif [[ "$file" == *.sh ]]; then
 echo "Shell script detected"
 [[ -x "$file" ]] || echo "! Warning: Script not executable"
 fi
 echo ""
 echo "Validation complete"
