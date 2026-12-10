#!/bin/bash

# Test folder and report file
DIR=~/os_project/subproject1/search_area
REPORT="$DIR/report.txt"

# Create the folder and sample files
mkdir -p "$DIR"
printf "apple\nbanana\napple\ncherry\nbanana\napple\n" > "$DIR/fruits.txt"
printf "linux is great\nbash is fun\nlinux rocks\n" > "$DIR/notes.txt"
echo "just a log line" > "$DIR/app.log"

# Start a report
echo " Search Report " > "$REPORT"

# search files by extension
echo "--- .txt files ---" >> "$REPORT"
find "$DIR" -name "*.txt" >> "$REPORT"

# Count the .txt files
echo "Number of .txt files:" >> "$REPORT"
find "$DIR" -name "*.txt" | wc -l >> "$REPORT"

cat "$REPORT"

# search for a word inside files
echo "  Lines containing 'linux' " >> "$REPORT"
grep "linux" "$DIR/notes.txt" >> "$REPORT"

# Count matching lines
echo "Number of lines with 'linux':" >> "$REPORT"
grep -c "linux" "$DIR/notes.txt" >> "$REPORT"

# count how many times each fruit appears
echo "  Fruit counts " >> "$REPORT"
sort "$DIR/fruits.txt" | uniq -c >> "$REPORT"

# first 2 and last 2 lines
echo "  First 2 lines of fruits.txt " >> "$REPORT"
head -n 2 "$DIR/fruits.txt" >> "$REPORT"
echo " Last 2 lines of fruits.txt " >> "$REPORT"
tail -n 2 "$DIR/fruits.txt" >> "$REPORT"

# Count lines, words, and characters
echo " wc of fruits.txt " >> "$REPORT"
wc "$DIR/fruits.txt" >> "$REPORT"

# Show the final report
cat "$REPORT"
