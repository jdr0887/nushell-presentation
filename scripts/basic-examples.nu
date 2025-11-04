#!/usr/bin/nu

# Example 1: Finding Large Files
# Find all files larger than 10MB in the current directory and sort them
ls | where size > 10mb | sort-by size

# Example 2: Inspecting an API Response
http get 'https://nodenormalization-sri.renci.org/openapi.json' | get info | select title version

# Example 3: Simple Looping and Scripting
# Iterate over a list of names
["Alice", "Bob", "Charlie"] | each { |it| print $"Hello, ($it)!" } | ignore


