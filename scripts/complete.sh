#!/bin/bash

echo "Enter task number to complete:"
read task_number

sed -i "${task_number}s/^/[COMPLETED] /" tasks.txt

total_tasks=$(wc -l < tasks.txt)
