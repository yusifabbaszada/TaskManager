#!/bin/bash

if [ -s tasks.txt ]; then
    echo "YOUR TASKS:"
    cat -n tasks.txt
else
    echo "No tasks found."
fi
