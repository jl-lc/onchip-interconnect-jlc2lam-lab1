#!/bin/bash

# Completely disable Cadence VNC attempts
export CDS_DISABLE_VNC=1
export CDS_USE_VNC=NO
export SKIP_CDS_DIALOG=TRUE
export CDS_AUTO_DISPLAY=NO
export CDS_VNC_INHIBIT=1

# Use Xvfb for display
echo "Starting virtual display..."
pkill -f "Xvfb :95" 2>/dev/null || true
Xvfb :95 -screen 0 1024x768x24 -ac &
XVFB_PID=$!
export DISPLAY=:95

# Run Ocean
echo "Running Ocean script: $1"
ocean -nograph -restore "$@"
EXIT_CODE=$?

# Cleanup
echo "Cleaning up..."
kill $XVFB_PID 2>/dev/null || true

exit $EXIT_CODE
