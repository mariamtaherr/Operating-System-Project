
#!/usr/bin/env bash

# Display the CPU Scheduling simulation results.
# This file only displays data; it does not calculate CT, TAT, or WT.
# Call calculate_results before calling display_results.

display_results() {
    local total_processes=${#process_ids[@]}
    local total_segments=${#execution_processes[@]}
    local i
    local served_count=0
    local idle_found=0

    echo
    echo "============================================================"
    echo "                 CPU SCHEDULING RESULTS"
    echo "============================================================"

    # 1. Served Processes
    echo
    echo "1) SERVED PROCESSES"
    echo "-------------------"

    for ((i=0; i<total_segments; i++)); do
        if [[ "${execution_processes[i]}" != "IDLE" ]]; then

            if (( served_count > 0 )); then
                printf " -> "
            fi

            printf "%s" "${execution_processes[i]}"
            served_count=$((served_count + 1))
        fi
    done

    if (( served_count == 0 )); then
        echo "No processes have been executed."
    else
        echo
    fi

    # 2. Gantt Chart / Timeline
    echo
    echo "2) GANTT CHART"
    echo "--------------"

    if (( total_segments == 0 )); then
        echo "No timeline data available."
    else

        # Print top border
        printf "  "
        for ((i=0; i<total_segments; i++)); do
            printf "+------------"
        done
        printf "+\n"

        # Print process names
        printf "  "
        for ((i=0; i<total_segments; i++)); do
            printf "| %-10s " "${execution_processes[i]}"
        done
        printf "|\n"

        # Print bottom border
        printf "  "
        for ((i=0; i<total_segments; i++)); do
            printf "+------------"
        done
        printf "+\n"

        # Print timeline values
        printf "  "
        printf "%-13s" "${execution_start_times[0]}"

        for ((i=0; i<total_segments; i++)); do
            printf "%-13s" "${execution_end_times[i]}"
        done

        echo
        echo
        echo "Timeline details:"

        for ((i=0; i<total_segments; i++)); do
            printf "%-8s : Start = %-6s End = %-6s\n" \
                "${execution_processes[i]}" \
                "${execution_start_times[i]}" \
                "${execution_end_times[i]}"
        done
    fi

    # 3. CPU Idle Periods
    echo
    echo "3) CPU IDLE PERIODS"
    echo "-------------------"

    for ((i=0; i<total_segments; i++)); do
        if [[ "${execution_processes[i]}" == "IDLE" ]]; then

            printf "IDLE: Start = %s, End = %s\n" \
                "${execution_start_times[i]}" \
                "${execution_end_times[i]}"

            idle_found=1
        fi
    done

    if (( idle_found == 0 )); then
        echo "No CPU idle periods."
    fi

    # 4. Process Results
    echo
    echo "4) PROCESS RESULTS"
    echo "------------------"

    printf "%-10s %-10s %-10s %-10s\n" \
        "PID" "CT" "TAT" "WT"

    printf "%-10s %-10s %-10s %-10s\n" \
        "----------" "----------" "----------" "----------"

    for ((i=0; i<total_processes; i++)); do
        printf "%-10s %-10s %-10s %-10s\n" \
            "${process_ids[i]}" \
            "${completion_times[i]:-N/A}" \
            "${turnaround_times[i]:-N/A}" \
            "${waiting_times[i]:-N/A}"
    done

    # 5. Average Results
    # Values are calculated in calculations.sh
    echo
    echo "5) AVERAGE RESULTS"
    echo "------------------"

    printf "Average Turnaround Time (TAT): %s\n" \
        "${average_turnaround_time:-N/A}"

    printf "Average Waiting Time (WT):     %s\n" \
        "${average_waiting_time:-N/A}"

    echo
    echo "============================================================"
}

