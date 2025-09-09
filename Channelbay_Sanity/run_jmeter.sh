#!/bin/bash

echo "JMeter Test Execution Options"
echo "============================="
echo ""

# Check if test file is provided
if [ "$1" = "" ]; then
    echo "Usage: $0 <test-file.jmx> [method]"
    echo ""
    echo "Available test files:"
    ls -1 *.jmx 2>/dev/null || echo "No .jmx files found"
    echo ""
    echo "Methods:"
    echo "  gui    - Open in GUI mode (default)"
    echo "  cmd    - Run in command line mode"
    echo "  simple - Try simple execution"
    exit 1
fi

TEST_FILE=$1
METHOD=${2:-gui}

echo "Test file: $TEST_FILE"
echo "Method: $METHOD"
echo ""

case $METHOD in
    "gui")
        echo "Starting JMeter GUI..."
        echo "Command: jmeter -t $TEST_FILE"
        jmeter -t "$TEST_FILE"
        ;;
    "cmd")
        echo "Running JMeter in command line mode..."
        RESULT_FILE="${TEST_FILE%.jmx}_results_$(date +%Y%m%d_%H%M%S).jtl"
        echo "Command: jmeter -n -t $TEST_FILE -l $RESULT_FILE"
        jmeter -n -t "$TEST_FILE" -l "$RESULT_FILE"
        if [ -f "$RESULT_FILE" ]; then
            echo "Results saved to: $RESULT_FILE"
            echo "Sample results:"
            head -5 "$RESULT_FILE"
        fi
        ;;
    "simple")
        echo "Trying simple execution..."
        echo "Creating a basic HTTP test..."
        curl -s https://httpbin.org/get > /dev/null
        if [ $? -eq 0 ]; then
            echo "✓ HTTP test successful - httpbin.org is accessible"
        else
            echo "✗ HTTP test failed - check internet connection"
        fi
        ;;
    *)
        echo "Unknown method: $METHOD"
        echo "Use: gui, cmd, or simple"
        exit 1
        ;;
esac
