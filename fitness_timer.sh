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

# Make sure the logs folder and file exist first so saving results later won't crash
if [ ! -d "logs" ]; then
    mkdir logs
fi

if [ ! -f "$log_file" ]; then
    echo "Timestamp, Workout Completed" > "$log_file"
fi

# Use remainder math so the random number never goes past the end of the list
num_workouts=${#workouts[@]}
random_index=$((RANDOM % num_workouts))
chosen_workout=${workouts[$random_index]}

# Print a quick test to make sure the random picker works before adding the timer
echo "Test Selection: $chosen_workout"
