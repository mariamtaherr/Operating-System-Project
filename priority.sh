#!/usr/bin/env bash     
 SMALL_IS_HIGH=1

is_higher() {
    if (( SMALL_IS_HIGH )); then
        (( $1 < $2 ))
    else
        (( $1 > $2 ))
    fi
}


select_priority() {
    local best="" i p
    CANDIDATES=()

    for i in "${!priorities[@]}"; do
        
        [[ ${process_status[i]} == "ready" ]] || continue

        p=${priorities[i]}
        if [[ -z $best ]] || is_higher "$p" "$best"; then
            best=$p
            CANDIDATES=("$i")      
        elif (( p == best )); then
            CANDIDATES+=("$i")     
        fi
    done

    (( ${#CANDIDATES[@]} > 0 ))
}

