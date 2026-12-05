#!/bin/bash

# Disk Usage Report

show_report() {

    echo "================================"
    echo "       DISK USAGE REPORT"
    echo "================================"

    for path in / "$HOME"
    do
        read -r total used available percent < <(df -hP "$path" | awk 'NR==2 {print $2, $3, $4, $5}')

        usage=${percent%\%}

        echo ""
        echo "Location: $path"
        echo "Total Space: $total"
        echo "Used Space: $used"
        echo "Available Space: $available"
        echo "Usage: $percent"

        if [ "$usage" -ge 80 ]
        then
            echo "WARNING: Disk space is running low!"
        else
            echo "Status: Disk space is normal."
        fi
    done

    echo ""
    echo "================================"
    echo "       REPORT COMPLETED"
    echo "================================"
}

show_report
