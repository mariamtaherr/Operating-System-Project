
#!/bin/bash

calculate_results() {

    local total_processes=${#process_ids[@]}

    local i
    local total_waiting_time=0
    local total_turnaround_time=0

    turnaround_times=()
    waiting_times=()

    average_waiting_time=0
    average_turnaround_time=0

    if (( total_processes == 0 )); then
        echo "Error: No processes to calculate."
        return 1
    fi

    # Calculate CT, TAT and WT for each process
    for ((i=0; i<total_processes; i++))
    do
        if [[ ! ${completion_times[i]+_} ]]; then
            echo "Error: Missing completion time for process ${process_ids[i]}."
            return 1
        fi

        # Turnaround Time = CT - AT
        turnaround_times[i]=$((completion_times[i] - arrival_times[i]))

        # Waiting Time = TAT - BT
        waiting_times[i]=$((turnaround_times[i] - burst_times[i]))

        # Calculate totals
        total_waiting_time=$((total_waiting_time + waiting_times[i]))

        total_turnaround_time=$((total_turnaround_time + turnaround_times[i]))
    done

    # Calculate averages
    average_waiting_time=$(awk "BEGIN {printf \"%.2f\", $total_waiting_time / $total_processes}")

    average_turnaround_time=$(awk "BEGIN {printf \"%.2f\", $total_turnaround_time / $total_processes}")
}

