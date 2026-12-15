#!/usr/bin/env bash

update_process_status() {
    local count=${#process_ids[@]}
    local i

    for (( i=0; i<count; i++ )); do
         if [[ "${process_status[$i]}" == "finished" ]]; then
                continue
                fi
          if (( arrival_times[i] > current_time )); then
            	process_status[$i]="not_arrived"
                    else
                        process_status[$i]="ready"
                fi
                    done
                            }

get_ready_processes() {
	local count=${#process_ids[@]}
	local i
	ready_indices=()
	update_process_status
	for (( i=0; i<count; i++ )); do
	if [[ "${process_status[$i]}" == "ready" ]]; then
	ready_indices+=("$i")
	fi
	done
}
