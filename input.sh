
#!/bin/bash

# Check if a value is a non-negative integer
input_is_non_negative_integer() {
    [[ "$1" =~ ^[0-9]+$ ]]
}

# Check if a value is a positive integer
input_is_positive_integer() {
    [[ "$1" =~ ^[0-9]+$ ]] && (( $1 > 0 ))
}

# Check if a value is an integer (positive, negative, or zero)
input_is_integer() {
    [[ "$1" =~ ^-?[0-9]+$ ]]
}

# Check whether a PID already exists
input_pid_exists() {
    local new_pid="$1"
    local existing_pid

    for existing_pid in "${process_ids[@]}"; do
        if [[ "$existing_pid" == "$new_pid" ]]; then
            return 0
        fi
    done

    return 1
}

# Main input function
input_processes() {

    # Initialize shared arrays
    process_ids=()
    arrival_times=()
    burst_times=()
    priorities=()
    process_status=()

    local process_count
    local pid
    local at
    local bt
    local priority
    local i

    echo "================================="
    echo "       CPU Scheduling Input"
    echo "================================="

    # Read number of processes
    while true; do
        read -r -p "Enter number of processes: " process_count

        if input_is_positive_integer "$process_count"; then
            break
        else
            echo "Invalid input! Enter a positive integer."
        fi
    done

    # Read information for each process
    for ((i = 0; i < process_count; i++)); do

        echo
        echo "---------- Process $((i + 1)) ----------"

        # Read PID
        while true; do
            read -r -p "Enter Process ID: " pid

            if [[ -z "$pid" ]]; then
                echo "PID cannot be empty!"

            elif [[ "$pid" == "IDLE" ]]; then
                echo "IDLE is a reserved PID. Choose another ID."

            elif input_pid_exists "$pid"; then
                echo "This PID already exists! Enter a unique PID."

            else
                break
            fi
        done

        # Read Arrival Time
        while true; do
            read -r -p "Enter Arrival Time (AT): " at

            if input_is_non_negative_integer "$at"; then
                break
            else
                echo "Invalid AT! Enter a non-negative integer."
            fi
        done

        # Read Burst Time
        while true; do
            read -r -p "Enter Burst Time (BT): " bt

            if input_is_positive_integer "$bt"; then
                break
            else
                echo "Invalid BT! Enter a positive integer."
            fi
        done

        # Read Priority
        while true; do
            read -r -p "Enter Priority: " priority

            if input_is_non_negative_integer "$priority"; then
                break
            else
                echo "Invalid Priority! Enter a non-negative integer."
            fi
        done

        # Store process information in shared arrays
        process_ids[i]="$pid"
        arrival_times[i]="$at"
        burst_times[i]="$bt"
        priorities[i]="$priority"

        # Set initial process status
        if (( at == 0 )); then
            process_status[i]="ready"
        else
            process_status[i]="not_arrived"
        fi

        echo "Process $pid added successfully!"

    done

    echo
    echo "================================="
    echo "All processes entered successfully!"
    echo "================================="
}

