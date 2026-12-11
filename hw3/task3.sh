#!/bin/bash

####################################
# Name: Ishaan Srivastava
# CSE 391 - Autumn 2026
# Homework 3 - Task 3
####################################

function problem6 {
  # Type your answer to problem #6 below this line
  find . -type d -name "dir*" -exec rm -rf {} +
}

function problem7 {
  # Type your answer to problem #7 below this line
  seq 1 9 | xargs mkdir
}

function problem8 {
  # Type your answer to problem #8 below this line
  javac CheckTransactions.java && java CheckTransactions 2> err.log
}
