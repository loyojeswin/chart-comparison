@echo off
echo Starting ALL chart library comparison projects...
echo.

echo Starting existing projects...
echo Starting PixiJS project on port 8080...
start "PixiJS Demo" cmd /k "cd /d pixijs-project && mvn spring-boot:run"

echo Starting ECharts project on port 8081...
start "ECharts Demo" cmd /k "cd /d echarts-project && mvn spring-boot:run"

echo Starting Highcharts project on port 8082...
start "Highcharts Demo" cmd /k "cd /d highcharts-project && mvn spring-boot:run"

echo.
echo Starting new projects...
echo Starting iChart project on port 8083...
start "iChart Demo" cmd /k "cd /d ichart-project && mvn spring-boot:run"

echo Starting SciChart project on port 8084...
start "SciChart Demo" cmd /k "cd /d scichart-project && mvn spring-boot:run"

echo Starting CanvasJS project on port 8085...
start "CanvasJS Demo" cmd /k "cd /d canvasjs-project && mvn spring-boot:run"

echo Starting D3.js project on port 8086...
start "D3.js Demo" cmd /k "cd /d d3js-project && mvn spring-boot:run"

echo.
echo All projects are starting...
echo.
echo ========================================
echo           ACCESS URLs
echo ========================================
echo EXISTING PROJECTS:
echo - PixiJS:     http://localhost:8080
echo - ECharts:    http://localhost:8081
echo - Highcharts: http://localhost:8082
echo.
echo NEW PROJECTS:
echo - iChart:     http://localhost:8083
echo - SciChart:   http://localhost:8084  
echo - CanvasJS:   http://localhost:8085
echo - D3.js:      http://localhost:8086
echo ========================================
echo.
echo Press any key to exit...
pause > nul
