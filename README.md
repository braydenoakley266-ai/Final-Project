# Gaming Session Fitness Timer

A lightweight Bash background utility designed to help gamers stay active, maintain good posture, and balance health goals seamlessly with long gaming sessions.

## The Problem
During long gaming sessions, it is incredibly easy to lose track of time and remain sedentary for hours, leading to poor posture and a lack of daily physical activity. This project solves that problem by running a lightweight timer utility in the background that automates movement reminders and tracks quick, mid-session micro-workouts.

## How It Works
When launched, the script loads a list of micro-workouts from `workouts.txt` and gives you the option to add your own custom exercises. It then runs continuously in the background using a countdown timer loop. Every hour, it randomly selects a workout from your list, rings a terminal bell alert, and waits for you to confirm completion before logging the timestamp and exercise to `logs/workout_log.csv`.

![System Diagram](documentation/system_diagram.jpg)

## Tech Stack
- **Language:** Bash Scripting (Bourne Again SHell)
- **Libraries & Built-in Utilities:** None required externally; uses native shell features and core utilities (`sleep`, `read`, `date`, `echo`, `mapfile`, `$RANDOM`)
- **External Tools:** Git (for cloning the repository)
- **Data Storage:** Local plain text files (`workouts.txt` for exercise storage and `logs/workout_log.csv` for timestamped workout logs via `>>` redirection)

## Setup & Usage Instructions

### Prerequisites
- Any Unix-like terminal environment (Linux, macOS, WSL, or Git Bash on Windows) with `bash` and `git` installed.

### Step-by-Step Setup
1. Clone this repository to your local machine:
   ```bash
   git clone https://github.com/braydenoakley266-ai/Final-Project
   ```
2. Navigate into the project folder:
   ```bash
   cd Final-Project
   ```
3. Give the script executable permissions:
   ```bash
   chmod +x fitness_timer.sh
   ```
4. Run the script:
   ```bash
   ./fitness_timer.sh
   ```

### Example Input & Output
**Terminal Interaction:**
```text
Want to add a custom workout first? (y/n): y
Type your custom workout (example: 15 Burpees): 15 Burpees
Added '15 Burpees' to your workout list!
Gaming Fitness Timer started! Press Ctrl+C anytime to stop.

========================================
TIME FOR A BREAK!
Your workout: 15 Burpees
========================================
Press [Enter] once you finish your workout...
Saved! Timer restarting...
```

**Resulting Entry in `logs/workout_log.csv`:**
```csv
Timestamp,Workout Completed
2026-11-29 20:04:15,15 Burpees
```

## Roadmap
- [x] Set up repository structure and local CSV log initialization
- [x] Build workout array and `$RANDOM` exercise selector
- [x] Implement continuous background `sleep` timer loop
- [x] Add terminal alert banner and interactive `read` confirmation prompt
- [x] Log completed workouts with timestamps into `logs/workout_log.csv`
- [x] Allow users to add custom workouts to a persistent `workouts.txt` list
- [ ] Add customizable break interval input in minutes
- [ ] Implement native desktop GUI notifications
- [ ] Generate automated weekly progress summaries in the console

## Demo
[https://drive.google.com/file/d/1zgspF1mTFnIpR8xptw8TXQudyN77o5_d/view?usp=sharing]
