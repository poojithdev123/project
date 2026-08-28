#!/bin/bash

project_dir=$(pwd)

if [ -d "$project_dir" ]; then

    echo "Directory exists: $project_dir"

    total_files=$(find "$project_dir" -maxdepth 1 -type f | wc -l)
    echo "Total number of files: $total_files"

    disk_usage=$(du -sh "$project_dir" | cut -f1)
    echo "Total disk usage:$disk_usage"

    echo -n "Files sorted by modification time:"
    ls -lt "$project_dir"

    echo "Analysis Completed"

else
    echo "Directory does not exist."
fi
