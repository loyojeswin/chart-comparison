# Highcharts Performance Demo

## Overview
This Spring Boot application demonstrates high-performance bar chart rendering using Highcharts with the Boost module for WebGL acceleration and large dataset optimization.

## Key Features
- **Highcharts Latest** with Boost module
- **WebGL Acceleration** via Boost module for datasets > 5,000 points
- **GPU Translations** for hardware acceleration
- **Export Capabilities** built-in
- **Performance Monitoring** with real-time metrics

## Highcharts Advantages
- **Mature Library**: Industry-standard with extensive documentation
- **Boost Module**: Automatic WebGL acceleration for large datasets
- **Export Features**: Built-in export to PNG, PDF, SVG
- **Accessibility**: Excellent accessibility support
- **Professional Support**: Commercial support available

## Performance Optimizations
```javascript
// Boost module configuration
boost: {
    useGPUTranslations: true,
    usePreAllocated: true,
    seriesThreshold: 5000,
    allowForce: true
},

// Turbo threshold
turboThreshold: 0,

// Crop threshold for visible points
cropThreshold: 300
```

## Setup
```bash
mvn spring-boot:run
```
Access at: http://localhost:8081

## API Endpoints
- `GET /` - Main chart interface
- `GET /api/data/sample` - 100 data points
- `GET /api/data/full` - 10,000 data points

## Configuration Options
- **Boost Threshold**: Configurable activation point (default: 5,000)
- **Animation**: Enable/disable with easing options
- **GPU Translations**: WebGL acceleration toggle

## Expected Performance
- **Load Time**: ~45ms for 10K points
- **Render Time**: ~180ms for 10K points
- **Memory Usage**: ~30MB for large datasets
- **Boost Activation**: Automatic for datasets > 5,000 points

## Licensing Note
Highcharts requires a commercial license for commercial use. Free for non-commercial and personal projects.
