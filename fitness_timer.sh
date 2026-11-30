#!/bin/bash

workout_file="workouts.txt"
log_file="logs/workout_log.csv"

# Set break timer in seconds (3600 = 1 hour; use 5 while testing)
wait_seconds=3600

# Create a default workout file on first run so the script always has exercises ready
if [ ! -s "$workout_file" ]; then
    echo "20 Pushups" > "$workout_file"
    echo "30 Bodyweight Squats" >> "$workout_file"
    echo "1-Minute Plank" >> "$workout_file"
    echo "25 Jumping Jacks" >> "$workout_file"
    echo "15 Lunges per leg" >> "$workout_file"
    echo "30-Second Wall Sit" >> "$workout_file"
fi

# Make sure the logs folder and CSV header exist before saving results
if [ ! -d "logs" ]; then
    mkdir logs
fi

if [ ! -s "$log_file" ]; then
    echo "Timestamp, Workout Completed" > "$log_file"
fi

# Let the user add a custom workout before the timer starts if n (nothing will happen)
read -p "Want to add a custom workout first? (y/n): " add_choice
if [ "$add_choice" = "y" ] || [ "$add_choice" = "Y" ]; then
    read -p "Type your custom workout (example: 15 Burpees): " new_workout
    if [ -n "$new_workout" ]; then
        echo "$new_workout" >> "$workout_file"
        echo "Added '$new_workout' to your workout list!"
    fi
fi

# Load all default and custom workouts from the text file into a list
mapfile -t workouts < "$workout_file"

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
