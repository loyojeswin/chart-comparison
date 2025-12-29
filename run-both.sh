#!/bin/bash

echo "Starting Chart Performance Comparison Demo"
echo "=========================================="

echo ""
echo "Starting ECharts project on port 8080..."
cd echarts-project
mvn spring-boot:run &
ECHARTS_PID=$!
cd ..

echo ""
echo "Waiting 10 seconds before starting Highcharts project..."
sleep 10

echo ""
echo "Starting Highcharts project on port 8081..."
cd highcharts-project
mvn spring-boot:run &
HIGHCHARTS_PID=$!
cd ..

echo ""
echo "Waiting 10 seconds before starting PixiJS project..."
sleep 10

echo ""
echo "Starting PixiJS project on port 8082..."
cd pixijs-project
mvn spring-boot:run &
PIXIJS_PID=$!
cd ..

echo ""
echo "All three applications are starting..."
echo ""
echo "ECharts Demo: http://localhost:8080"
echo "Highcharts Demo: http://localhost:8081"
echo "PixiJS Demo: http://localhost:8082"
echo ""
echo "Press Ctrl+C to stop all applications"

# Wait for user interrupt
trap "echo 'Stopping applications...'; kill $ECHARTS_PID $HIGHCHARTS_PID $PIXIJS_PID; exit" INT
wait
