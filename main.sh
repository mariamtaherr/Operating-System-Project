
#!/bin/bash

# Load all project modules
source input.sh
source process_manager.sh
source priority.sh
source sjf.sh
source calculations.sh
source simulation.sh
source output.sh

# Get process information
input_processes

# Run CPU Scheduling simulation
run_cpu_simulation || exit 1

# Calculate scheduling results
calculate_results || exit 1

# Display final results
display_results

