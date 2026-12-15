
#!/bin/bash

current_time=0
selected_process_index=-1

execution_processes=()
execution_start_times=()
execution_end_times=()


run_cpu_simulation() {

    local total_processes=${#process_ids[@]}

    if (( total_processes == 0 )); then
        echo "Error: No processes to simulate."
        return 1
    fi

    local completed_count=0

    local i
    local j
    local next_arrival
    local start_time
    local end_time
    local index

    current_time=0
    selected_process_index=-1
    completion_times=()

    execution_processes=()
    execution_start_times=()
    execution_end_times=()

    process_status=()

    for (( i=0; i<total_processes; i++ )); do

        if (( arrival_times[i] == 0 )); then
            process_status[i]="ready"
        else
            process_status[i]="not_arrived"
        fi

    done

    while (( completed_count < total_processes )); do

        get_ready_processes

        if ! select_priority; then

            next_arrival=-1

            for (( j=0; j<total_processes; j++ )); do

                if [[ "${process_status[$j]}" == "not_arrived" ]]; then

                    if (( next_arrival == -1 ||
                          arrival_times[j] < next_arrival )); then

                        next_arrival=${arrival_times[$j]}

                    fi

                fi

            done

            if (( next_arrival == -1 )); then
                echo "Error: No unfinished process found."
                return 1
            fi

            execution_processes+=("IDLE")
            execution_start_times+=("$current_time")
            execution_end_times+=("$next_arrival")

            current_time=$next_arrival

            continue

        fi

        find_shortest_job "${CANDIDATES[@]}"

        if (( selected_process_index < 0 ||
              selected_process_index >= total_processes )); then

            echo "Error: Invalid selected process index."
            return 1

        fi

        index=$selected_process_index

        start_time=$current_time
        end_time=$(( current_time + burst_times[index] ))

        execution_processes+=("${process_ids[index]}")
        execution_start_times+=("$start_time")
        execution_end_times+=("$end_time")

        completion_times[$index]=$end_time

        process_status[$index]="finished"

        current_time=$end_time

        completed_count=$(( completed_count + 1 ))

        selected_process_index=-1

    done
}

