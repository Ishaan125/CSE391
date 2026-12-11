#!/bin/bash

####################################
# Name: Ishaan Srivastava
# CSE 391 - Autumn 2026
# Homework 4
####################################

function print_link {
  echo "https://gitlab.cs.washington.edu/cse391/26au/hw4/ishaan03"
}

function problem1 {
  # Type your answer to problem #1 below this line
  git log -1
}

function problem2 {
  # Type your answer to problem #2 below this line
  git diff HEAD~2 HEAD
}

function problem3 {
  # Type your answer to problem #3 below this line
  git blame Factorial.java
}
