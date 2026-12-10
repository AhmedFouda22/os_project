#!/bin/bash

#Absolute path to test folder
BASE="$HOME/os_project/subproject1/test_area"

#check if the  folder already exist
if [ -d "$BASE" ];then
   echo "Directory already exist"
else
   echo "creating Directory .."
fi

#create main folder and 3 subfolders
mkdir -p "$BASE/docs" "$BASE/images" "$BASE/backup"

#create sample files
echo "Hello  os project" > "$BASE/docs/notes.txt"
echo "Linux is fun" > "$BASE/docs/linux.txt"
echo "temporary data" > "$BASE/docs/temp_test.txt"

#Go into test folder
cd "$BASE" || exit
echo "Now in: $(pwd)"

#copy,move, and rename using relative paths
cp docs/notes.txt backup/notes_copy.txt
mv docs/linux.txt images/linux_moved.txt
mv docs/notes.txt docs/notes_renamed.txt

#show the structure
echo " Directory structure "
tree "$BASE"

#Delete only the test file
if [ -f "$BASE/docs/temp_test.txt" ];then
   rm "$BASE/docs/temp_test.txt"
   echo "Removed temp_test.txt"
else
   echo "temp_test.txt not found"
fi 

# Final Structrue
echo "Final Structure"
tree "$BASE"
