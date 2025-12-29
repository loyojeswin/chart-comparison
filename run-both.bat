@echo off
echo Starting Chart Performance Comparison Demo
echo ==========================================

echo.
echo Starting ECharts project on port 8080...
start "ECharts Demo" cmd /c "cd echarts-project && mvn spring-boot:run"

echo.
echo Waiting 10 seconds before starting Highcharts project...
timeout /t 10 /nobreak > nul

echo.
echo Starting Highcharts project on port 8081...
start "Highcharts Demo" cmd /c "cd highcharts-project && mvn spring-boot:run"

echo.
echo Waiting 10 seconds before starting PixiJS project...
timeout /t 10 /nobreak > nul

echo.
echo Starting PixiJS project on port 8082...
start "PixiJS Demo" cmd /c "cd pixijs-project && mvn spring-boot:run"

echo.
echo All three applications are starting...
echo.
echo ECharts Demo: http://localhost:8080
echo Highcharts Demo: http://localhost:8081
echo PixiJS Demo: http://localhost:8082
echo.
echo Press any key to exit...
pause > nul
