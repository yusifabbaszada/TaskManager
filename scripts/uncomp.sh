#!/bin/bash

echo "Enter task number to uncomplete:"
read task_number

sed -i "${task_number}s/^\[COMPLETED\] //" tasks.txt

total_tasks=$(wc -l < tasks.txt)
