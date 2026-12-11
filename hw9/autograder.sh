#!/bin/bash

####################################
# Name: Ishaan Srivastava
# CSE 391 - Autumn 2026
# Homework 9
####################################

# 1. Check args
if [ $# -ne 1 ]; then
    echo "Usage: ./autograder.sh MAXPOINTS"
    exit 1
fi

MAX_POINTS=$1

# 2. Print welcome
echo "Autograding CSE 391 Homework"
echo "Grading with a max score of $MAX_POINTS"
echo ""

# 3. Iterate over directories in students
for student_dir in students/*; do
    [ -d "$student_dir" ] || continue
    student=$(basename "$student_dir")
    echo "Processing $student ..."

    # 4. Check if task1.sh exists
    if [ ! -f "$student_dir/task1.sh" ]; then
        echo "$student did not turn in the assignment"
        score=0
    else
        # Run task1.sh inside the student's directory as the working directory
        # Redirect stderr too (2>&1) in case of errors
        (cd "$student_dir" && bash ./task1.sh) > actual_output.txt 2>&1

        unmatched=$(diff -w expected.txt actual_output.txt | grep -E "^[<>]" | wc -l)
        rm -f actual_output.txt

        # 5. Check correctness and calculate score
        if [ "$unmatched" -eq 0 ]; then
            echo "$student has correct output"
            score=$MAX_POINTS
        else
            echo "$student has incorrect output ($unmatched lines do not match)"
            score=$((MAX_POINTS - 5 * unmatched))
            if [ "$score" -lt 0 ]; then
                score=0
            fi
        fi
    fi

    # 6. Print final
    echo "$student has earned a score of $score / $MAX_POINTS"
    echo ""
done