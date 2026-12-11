#!/bin/bash

####################################
# Name: Ishaan Srivastava
# CSE 391 - Autumn 2026
# Homework 3 - Task 2
####################################

function problem1 {
  # Type your answer to problem #1 below this line
  cut -d, -f1 intro_survey_26au.csv
}

function problem2 {
  # Type your answer to problem #2 below this line
  cat intro_survey_26au.csv > combined_results.csv && tail -n +2 intro_survey_26sp.csv >> combined_results.csv  
}

function problem3 {
  # Type your answer to problem #3 below this line
  tail -n +2 combined_results.csv | grep -i "any" | cut -d, -f3 | grep -i "cat" | wc -l
}

function problem4 {
  # Type your answer to problem #4 below this line
  tail -n +2 combined_results.csv | cut -d, -f1 | sort -f | uniq -ci | sort -rn | head -n 3 
}

function problem5 {
  # Type your answer to problem #5 below this line
  # How many students prefer dogs over cats in the 26 autumn survey?
  grep -i "dog" intro_survey_26au.csv | wc -l
}
