#!/bin/bash

target=80
running_pids=()

trap "kill ${running_pids[*]} 2>/dev/null; exit" SIGINT

get_load() {
    top -bn1 | awk '/Cpu\(s\)/ { print 100 - $8 }'
}

burn_cpu() {
    while :; do :; done
}

while true; do
    load=$(get_load | awk '{printf "%.0f", $1}')
    echo "Load: ${load}% | Running: ${#running_pids[@]}"

    if [ "$load" -lt "$target" ]; then
        for i in {1..10}; do
            bash -c 'while :; do :; done' &
            running_pids+=($!)
        done
        echo "→ Added 10 processes"
    fi

    sleep 5
done
