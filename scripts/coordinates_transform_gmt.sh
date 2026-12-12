#!/bin/bash
read -p "Enter input CSV file: " input
read -p "Enter output CSV file: " output
read -p "Enter the X-coordinate column number: " x
read -p "Enter the Y-coordinate column number: " y
read -p "Enter the source projection: " source_projection
read -p "Enter the final result projection: " final_result_projection
read -p "Enter the region (-R): " region


awk -F',' -v OFS=',' -v x="$x" -v y="$y" -v s="$source_projection" -v d="$final_result_projection" -v r="$region" '
NR==1 {print; next} {a=$x; b=$y; 
# Convert source projected coordinates to geographic coordinates. Inverse transformation takes place when the source is not geographical coordinates
if(s!="geo") {("echo " a " " b " | gmt mapproject -R" r " -J" s " -C -F -I") | getline p; split(p,c,/[[:space:]]+/); a=c[1]; b=c[2]} 
# Convert geographic coordinates to the destination projection
if(d!="geo") {("echo " a " " b " | gmt mapproject -R" r " -J" d " -C -F") | getline p; split(p,c,/[[:space:]]+/); $x=c[1]; $y=c[2]} else {$x=a; $y=b} print}' "$input" > "$output"