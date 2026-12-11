#!/bin/bash

calculate_results() {

    local total_processes=${#process_ids[@]}

    local total_waiting_time=0
    local total_turnaround_time=0

    average_waiting_time=0
    average_turnaround_time=0

    # Calculate CT, TAT and WT for each process
    for ((i=0; i<total_processes; i++))
    do
        # Turnaround Time = CT - AT
        turnaround_times[i]=$((completion_times[i] - arrival_times[i]))

        # Waiting Time = TAT - BT
        waiting_times[i]=$((turnaround_times[i] - burst_times[i]))

        # Calculate totals
        total_waiting_time=$((total_waiting_time + waiting_times[i]))

        total_turnaround_time=$((total_turnaround_time + turnaround_times[i]))
    done

    # Calculate averages
    if (( total_processes > 0 ))
    then
        average_waiting_time=$(awk "BEGIN {printf \"%.2f\", $total_waiting_time / $total_processes}")

        average_turnaround_time=$(awk "BEGIN {printf \"%.2f\", $total_turnaround_time / $total_processes}")
    fi
}
