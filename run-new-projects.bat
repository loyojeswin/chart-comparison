@echo off
echo Starting all new chart library projects...
echo.

echo Starting Chart.js project on port 8083...
start "Chart.js Demo" cmd /k "cd /d ichart-project && mvn spring-boot:run"

echo Starting SciChart project on port 8084...
start "SciChart Demo" cmd /k "cd /d scichart-project && mvn spring-boot:run"

echo Starting CanvasJS project on port 8085...
start "CanvasJS Demo" cmd /k "cd /d canvasjs-project && mvn spring-boot:run"

echo Starting D3.js project on port 8086...
start "D3.js Demo" cmd /k "cd /d d3js-project && mvn spring-boot:run"

echo.
echo All new projects are starting...
echo.
echo Access URLs:
echo - Chart.js: http://localhost:8083
echo - SciChart: http://localhost:8084  
echo - CanvasJS: http://localhost:8085
echo - D3.js:    http://localhost:8086
echo.
echo Press any key to exit...
pause > nul
