#!/bin/bash

# Keep workouts in a list so the script works offline with no extra files
workouts=(
    "20 Pushups"
    "30 Bodyweight Squats"
    "1-Minute Plank"
    "25 Jumping Jacks"
    "15 Lunges per leg"
    "30-Second Wall Sit"
)

log_file="logs/workout_log.csv"

# Set break timer in seconds (3600 = 1 hour; use 5 while testing so you don't wait an hour)
wait_seconds=3600

# Make sure the logs folder and header exist even if the file starts empty
if [ ! -d "logs" ]; then
    mkdir logs
fi

if [ ! -s "$log_file" ]; then
    echo "Timestamp,Workout Completed" > "$log_file"
fi

echo "Gaming Fitness Timer started! Press Ctrl+C anytime to stop."

# Loop forever so the timer keeps reminding you throughout a long gaming session
while true; do
    sleep "$wait_seconds"

    # Use remainder math so the random number never goes past the end of the list
    num_workouts=${#workouts[@]}
    random_index=$((RANDOM % num_workouts))
    chosen_workout=${workouts[$random_index]}

    # Ring the terminal bell and print the workout so you notice it while gaming
    echo -e "\a"
    echo "========================================"
    echo "TIME FOR A BREAK!"
    echo "Your workout: $chosen_workout"
    echo "========================================"

    # Pause the timer until you finish the workout and press Enter
    read -p "Press [Enter] once you finish your workout..."

    # Save the current date and workout to the CSV file so you can track progress
    current_time=$(date "+%Y-%m-%d %H:%M:%S")
    echo "$current_time,$chosen_workout" >> "$log_file"

    echo "Saved! Timer restarting..."
done
