#!/bin/bash

# Daily Sanity Test Runner Script for ChannelBay
# This script runs the daily sanity tests and can be scheduled with cron

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PYTHON_SCRIPT="$SCRIPT_DIR/daily_sanity_automation.py"
LOG_DIR="$SCRIPT_DIR/Test_Reports"
VENV_PATH="$SCRIPT_DIR/venv"  # Adjust if using virtual environment

# Create log directory if it doesn't exist
mkdir -p "$LOG_DIR"

# Function to log with timestamp
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_DIR/daily_sanity_scheduler.log"
}

# Function to send email notification (optional)
send_notification() {
    local subject="$1"
    local body="$2"
    local report_file="$3"
    
    # Uncomment and configure if you want email notifications
    # echo "$body" | mail -s "$subject" -a "$report_file" your-email@example.com
    
    log_message "Notification: $subject"
}

# Start execution
log_message "========================================"
log_message "Starting Daily Sanity Test Execution"
log_message "========================================"

# Change to script directory
cd "$SCRIPT_DIR" || {
    log_message "ERROR: Could not change to script directory: $SCRIPT_DIR"
    exit 1
}

# Activate virtual environment if it exists
if [ -d "$VENV_PATH" ]; then
    log_message "Activating virtual environment: $VENV_PATH"
    source "$VENV_PATH/bin/activate" || {
        log_message "WARNING: Could not activate virtual environment"
    }
fi

# Check if Python script exists
if [ ! -f "$PYTHON_SCRIPT" ]; then
    log_message "ERROR: Python script not found: $PYTHON_SCRIPT"
    exit 1
fi

# Run the daily sanity tests
log_message "Executing daily sanity tests..."
python3 "$PYTHON_SCRIPT" 2>&1 | tee -a "$LOG_DIR/daily_sanity_scheduler.log"
EXIT_CODE=${PIPESTATUS[0]}

# Check execution result
if [ $EXIT_CODE -eq 0 ]; then
    log_message "Daily sanity tests completed successfully"
    
    # Find the latest Excel report
    LATEST_REPORT=$(find "$LOG_DIR" -name "Daily_Sanity_Report_*.xlsx" -type f -printf '%T@ %p\n' | sort -n | tail -1 | cut -d' ' -f2-)
    
    if [ -n "$LATEST_REPORT" ]; then
        log_message "Latest report: $LATEST_REPORT"
        send_notification "ChannelBay Daily Sanity Tests - COMPLETED" "Daily sanity tests completed successfully. Please find the report attached." "$LATEST_REPORT"
    else
        log_message "WARNING: No Excel report found"
        send_notification "ChannelBay Daily Sanity Tests - COMPLETED (No Report)" "Daily sanity tests completed but no Excel report was generated."
    fi
    
else
    log_message "ERROR: Daily sanity tests failed with exit code: $EXIT_CODE"
    send_notification "ChannelBay Daily Sanity Tests - FAILED" "Daily sanity tests failed. Please check the logs for details."
fi

# Cleanup old reports (keep last 30 days)
log_message "Cleaning up old reports..."
find "$LOG_DIR" -name "Daily_Sanity_Report_*.xlsx" -type f -mtime +30 -delete 2>/dev/null
find "$LOG_DIR" -name "sanity_run_*.log" -type f -mtime +30 -delete 2>/dev/null
find "$LOG_DIR" -type d -name "*_202*" -mtime +30 -exec rm -rf {} \; 2>/dev/null

log_message "========================================"
log_message "Daily Sanity Test Execution Finished"
log_message "========================================"

# Deactivate virtual environment if it was activated
if [ -n "$VIRTUAL_ENV" ]; then
    deactivate
fi

exit $EXIT_CODE
