#!/bin/bash

####################################
# Name: Ishaan Srivastava
# CSE 391 - Autumn 2026
# Homework 8 - Task 1
####################################

function problem1 {
  # Type your answer to problem #1 below this line
  tar -xzvf hw8.tar.gz
}

function problem2 {
  # Type your answer to problem #2 below this line
  chmod uo+x README.md
}

function problem3 {
  # Type your answer to problem #3 below this line
  find -name "*.java" | xargs chmod ugo+r
}

function problem4 {
  # Type your answer to problem #4 below this line
  find -name "*.html" | xargs chmod 744
}

function problem5 {
  # Type your answer to problem #5 below this line
  chgrp -R wheel .
}

function problem6 {
  # Type your answer to problem #6 below this line
  umask 377
}

function problem7 {
  # Type your answer to problem #7 below this line
  sudo cat /etc/ssh/sshd_config
}
