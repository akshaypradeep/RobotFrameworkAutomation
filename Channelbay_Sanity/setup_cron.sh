#!/bin/bash

# Setup script for daily sanity test cron job

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CRON_JOB="0 6 * * * $SCRIPT_DIR/run_daily_sanity.sh"

echo "ChannelBay Daily Sanity Test - Cron Setup"
echo "=========================================="
echo "Script directory: $SCRIPT_DIR"
echo "Proposed cron job: $CRON_JOB"
echo ""

# Check if cron job already exists
if crontab -l 2>/dev/null | grep -q "run_daily_sanity.sh"; then
    echo "⚠️  A cron job for daily sanity tests already exists:"
    crontab -l | grep "run_daily_sanity.sh"
    echo ""
    read -p "Do you want to replace it? (y/N): " replace
    if [[ $replace =~ ^[Yy]$ ]]; then
        # Remove existing cron job
        crontab -l | grep -v "run_daily_sanity.sh" | crontab -
        echo "✓ Existing cron job removed"
    else
        echo "Setup cancelled."
        exit 0
    fi
fi

echo "Setting up cron job options:"
echo "1. Daily at 6:00 AM (0 6 * * *)"
echo "2. Weekdays only at 6:00 AM (0 6 * * 1-5)" 
echo "3. Custom time"
echo "4. Cancel"

read -p "Choose option (1-4): " option

case $option in
    1)
        CRON_TIME="0 6 * * *"
        DESCRIPTION="Daily at 6:00 AM"
        ;;
    2)
        CRON_TIME="0 6 * * 1-5"
        DESCRIPTION="Weekdays at 6:00 AM"
        ;;
    3)
        echo "Enter cron time format (minute hour day month weekday):"
        echo "Examples:"
        echo "  0 8 * * * = Daily at 8:00 AM"
        echo "  30 7 * * 1-5 = Weekdays at 7:30 AM"
        echo "  0 22 * * 0 = Sundays at 10:00 PM"
        read -p "Enter cron time: " CRON_TIME
        DESCRIPTION="Custom schedule: $CRON_TIME"
        ;;
    4)
        echo "Setup cancelled."
        exit 0
        ;;
    *)
        echo "Invalid option. Setup cancelled."
        exit 1
        ;;
esac

# Create the cron job
NEW_CRON_JOB="$CRON_TIME $SCRIPT_DIR/run_daily_sanity.sh"

# Add to crontab
(crontab -l 2>/dev/null; echo "$NEW_CRON_JOB") | crontab -

if [ $? -eq 0 ]; then
    echo "✓ Cron job added successfully!"
    echo "  Schedule: $DESCRIPTION"
    echo "  Command: $SCRIPT_DIR/run_daily_sanity.sh"
    echo ""
    echo "Current crontab:"
    crontab -l | grep "run_daily_sanity.sh"
    echo ""
    echo "To view all cron jobs: crontab -l"
    echo "To edit cron jobs: crontab -e"
    echo "To remove this job: crontab -e (then delete the line)"
else
    echo "❌ Failed to add cron job"
    exit 1
fi

echo ""
echo "Setup complete! The daily sanity tests will run automatically."
echo "Check logs in: $SCRIPT_DIR/Test_Reports/"
