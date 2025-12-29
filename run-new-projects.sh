#!/bin/bash

echo "Starting all new chart library projects..."
echo

echo "Starting iChart project on port 8083..."
cd ichart-project
mvn spring-boot:run &
ICHART_PID=$!
cd ..

echo "Starting SciChart project on port 8084..."
cd scichart-project  
mvn spring-boot:run &
SCICHART_PID=$!
cd ..

echo "Starting CanvasJS project on port 8085..."
cd canvasjs-project
mvn spring-boot:run &
CANVASJS_PID=$!
cd ..

echo "Starting D3.js project on port 8086..."
cd d3js-project
mvn spring-boot:run &
D3JS_PID=$!
cd ..

echo
echo "All new projects are starting..."
echo
echo "Access URLs:"
echo "- iChart:   http://localhost:8083"
echo "- SciChart: http://localhost:8084"  
echo "- CanvasJS: http://localhost:8085"
echo "- D3.js:    http://localhost:8086"
echo
echo "Process IDs:"
echo "- iChart PID: $ICHART_PID"
echo "- SciChart PID: $SCICHART_PID"
echo "- CanvasJS PID: $CANVASJS_PID"
echo "- D3.js PID: $D3JS_PID"
echo
echo "Press Ctrl+C to stop all processes"

# Function to cleanup processes on exit
cleanup() {
    echo
    echo "Stopping all projects..."
    kill $ICHART_PID $SCICHART_PID $CANVASJS_PID $D3JS_PID 2>/dev/null
    echo "All projects stopped."
    exit 0
}

# Set trap to cleanup on exit
trap cleanup INT TERM

# Wait for all background processes
wait
