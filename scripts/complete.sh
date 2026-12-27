#!/bin/bash

echo "Enter task number to complete:"
read task_number

total_tasks=$(wc -l < tasks.txt)

if [[ "$task_number" =~ ^[0-9]+$ ]]; then

    if [ "$task_number" -ge 1 ] && [ "$task_number" -le "$total_tasks" ]; then

        if sed -n "${task_number}p" tasks.txt | grep -q "^\[COMPLETED\]"; then
            echo "This task is already completed!"
        else
            sed -i "${task_number}s/^/[COMPLETED] /" tasks.txt
            echo "Task completed successfully!"
        fi

    else
        echo "Invalid task number"
    fi

else
    echo "Please enter a valid number"
fi
