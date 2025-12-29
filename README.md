# Chart Performance Comparison: Multiple Libraries

This project provides a comprehensive comparison between multiple chart libraries for rendering high-performance bar charts with large datasets. The comparison now includes 7 different charting technologies.

## Project Structure

```
chart-comparison/
├── echarts-project/          # Spring Boot project with ECharts
├── highcharts-project/       # Spring Boot project with Highcharts
├── pixijs-project/           # Spring Boot project with PixiJS
├── ichart-project/           # Spring Boot project with iChart
├── scichart-project/         # Spring Boot project with SciChart
├── canvasjs-project/         # Spring Boot project with CanvasJS
├── d3js-project/             # Spring Boot project with D3.js
├── shared-data/              # Common JSON data files
├── generate-data.js          # Data generation script
├── run-all-projects.bat      # Run all projects (Windows)
├── run-new-projects.bat      # Run new projects only (Windows)
├── run-new-projects.sh       # Run new projects only (Unix)
├── NEW_PROJECTS_README.md    # Detailed info about new projects
└── README.md                 # This file
```

## Libraries Overview

### Original Libraries

#### Apache ECharts
- **Version**: 5.4.3 with ECharts-GL 2.0.9
- **Rendering**: Canvas/WebGL with hardware acceleration
- **Optimization**: Large dataset mode, progressive rendering, dirty rectangle optimization
- **Port**: 8081
- **Color Theme**: Blue

#### Highcharts
- **Version**: Latest with Boost module
- **Rendering**: SVG/Canvas with WebGL acceleration via Boost
- **Optimization**: Boost module for datasets > 5,000 points, GPU translations
- **Port**: 8082
- **Color Theme**: Green

#### PixiJS
- **Version**: 7.4.2
- **Rendering**: WebGL-powered 2D graphics
- **Optimization**: Hardware acceleration, sprite batching
- **Port**: 8080
- **Color Theme**: Blue

### New Libraries Added

#### iChart
- **Version**: 1.2.1
- **Rendering**: Canvas with interactive features
- **Optimization**: Hardware acceleration support, large dataset handling
- **Port**: 8083
- **Color Theme**: Orange

#### SciChart
- **Version**: 3.4.0
- **Rendering**: WebGL acceleration for scientific applications
- **Optimization**: Millions of data points support, real-time streaming
- **Port**: 8084
- **Color Theme**: Purple

#### CanvasJS
- **Version**: Latest
- **Rendering**: HTML5 Canvas with responsive design
- **Optimization**: 30+ chart types, mobile-friendly
- **Port**: 8085
- **Color Theme**: Pink

#### D3.js
- **Version**: 7.x
- **Rendering**: SVG with data binding
- **Optimization**: Custom transitions, unlimited customization
- **Port**: 8086
- **Color Theme**: Green

## Data

All projects use the same JSON dataset with the following structure:
```json
{
  "category": "Product_1",
  "value": 1250,
  "month": "2023-01",
  "region": "North",
  "subcategory": "SubCat_1",
  "timestamp": "2023-01-15T00:00:00.000Z"
}
```

- **Sample Dataset**: 100 data points
- **Medium Dataset**: 10,000 data points  
- **Large Dataset**: 100,000 data points
- **Generated with**: Realistic seasonal variations and regional distribution

## Setup Instructions

### Prerequisites
- Java 17 or higher
- Maven 3.6 or higher
- Node.js (for data generation)

### 1. Generate Data (Optional - already included)
```bash
cd chart-comparison
node generate-data.js
```

### 2. Run Individual Projects

#### Original Projects
```bash
# PixiJS (port 8080)
cd pixijs-project
mvn spring-boot:run

# ECharts (port 8081)
cd echarts-project
mvn spring-boot:run

# Highcharts (port 8082)
cd highcharts-project
mvn spring-boot:run
```

#### New Projects
```bash
# iChart (port 8083)
cd ichart-project
mvn spring-boot:run

# SciChart (port 8084)
cd scichart-project
mvn spring-boot:run

# CanvasJS (port 8085)
cd canvasjs-project
mvn spring-boot:run

# D3.js (port 8086)
cd d3js-project
mvn spring-boot:run
```

### 3. Run Multiple Projects Simultaneously

#### Run All Projects (Windows)
```bash
run-all-projects.bat
```

#### Run New Projects Only (Windows)
```bash
run-new-projects.bat
```

#### Run New Projects Only (Unix/Linux/Mac)
```bash
chmod +x run-new-projects.sh
./run-new-projects.sh
```

### 4. Access URLs
- **PixiJS**: http://localhost:8080
- **ECharts**: http://localhost:8081
- **Highcharts**: http://localhost:8082
- **iChart**: http://localhost:8083
- **SciChart**: http://localhost:8084
- **CanvasJS**: http://localhost:8085
- **D3.js**: http://localhost:8086

## Features

### ECharts Implementation
- **Canvas Renderer**: Hardware-accelerated rendering
- **Large Dataset Mode**: Automatic optimization for > 2,000 points
- **Progressive Rendering**: Renders data in chunks for better responsiveness
- **Dirty Rectangle**: Only redraws changed areas
- **Animation Control**: Configurable animations with performance impact measurement

### Highcharts Implementation
- **Boost Module**: Automatic WebGL acceleration for > 5,000 points
- **GPU Translations**: Hardware-accelerated transformations
- **Turbo Threshold**: Configurable threshold for optimization activation
- **Memory Management**: Efficient memory usage for large datasets
- **Export Capabilities**: Built-in export functionality

## Performance Testing

Both applications include:
- **Real-time Metrics**: Load time, render time, memory usage
- **Benchmark Mode**: Automated testing across different configurations
- **FPS Monitoring**: Animation performance tracking
- **Memory Profiling**: JavaScript heap usage monitoring

### Running Benchmarks
1. Open both applications
2. Click "Run Benchmark" button
3. Check browser console for detailed results
4. Compare metrics between implementations

## API Endpoints

All projects expose identical REST APIs:
- `GET /` - Main chart demonstration page
- `GET /api/data/sample` - Returns 100 data points
- `GET /api/data/medium` - Returns 10,000 data points
- `GET /api/data/large` - Returns 100,000 data points
- `GET /api/data/full` - Returns 10,000 data points (backward compatibility)

Each project runs on its own port, allowing simultaneous comparison.

## Configuration Options

### ECharts
- **Renderer**: Canvas (recommended) or SVG
- **Animation**: Enable/disable with performance impact
- **Large Mode**: Automatic activation threshold
- **Progressive**: Chunk size for progressive rendering

### Highcharts
- **Boost Threshold**: Configurable activation point (default: 5,000)
- **Animation**: Enable/disable with easing options
- **GPU Translations**: WebGL acceleration toggle
- **Crop Threshold**: Visible point rendering limit

## Performance Optimizations

### ECharts Optimizations
```javascript
// Large dataset mode
large: true,
largeThreshold: 2000,

// Progressive rendering
progressive: 400,
progressiveThreshold: 3000,

// Dirty rectangle optimization
useDirtyRect: true,

// Animation threshold
animationThreshold: 2000
```

### Highcharts Optimizations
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

// Crop threshold
cropThreshold: 300
```

## Expected Performance Results

### Test Environment
- **Browser**: Chrome on standard laptop
- **Dataset**: 10,000 data points (medium dataset)
- **Metrics**: Load time, render time, memory usage

### Typical Results
| Library | Load Time | Render Time | Memory Usage | Special Features |
|---------|-----------|-------------|--------------|------------------|
| PixiJS | ~40ms | ~150ms | ~20MB | WebGL Active |
| ECharts | ~50ms | ~200ms | ~25MB | Large Mode Active |
| Highcharts | ~45ms | ~180ms | ~30MB | Boost Active |
| iChart | ~55ms | ~220ms | ~22MB | Canvas Optimized |
| SciChart | ~35ms | ~120ms | ~28MB | WebGL Accelerated |
| CanvasJS | ~60ms | ~250ms | ~26MB | Responsive Mode |
| D3.js | ~70ms | ~300ms | ~24MB | SVG Transitions |

*Results may vary based on hardware and browser configuration*

## Troubleshooting

### Common Issues
1. **Port Conflicts**: Ensure ports 8080-8086 are available
2. **Memory Issues**: Use smaller datasets for testing on limited hardware
3. **Animation Performance**: Disable animations for better performance with large datasets
4. **Browser Compatibility**: Use modern browsers with WebGL support

### Performance Tips
1. **Disable animations** for datasets > 10,000 points
2. **Use Canvas renderer** in ECharts for better performance
3. **Enable Boost module** in Highcharts for large datasets
4. **Monitor memory usage** during extended testing with 100,000+ points
5. **Close other browser tabs** during benchmarking
6. **Use medium dataset (10,000 points)** for general performance testing
7. **Use large dataset (100,000 points)** only for stress testing

## Additional Resources

- **NEW_PROJECTS_README.md**: Detailed documentation for the four new chart libraries
- **Batch Scripts**: Convenient scripts to run multiple projects simultaneously
- **Shared Data**: Common dataset used across all projects for fair comparison

## License

This project is for educational and comparison purposes. Please refer to individual library licenses:
- **PixiJS**: MIT License
- **ECharts**: Apache License 2.0
- **Highcharts**: Commercial license required for commercial use
- **iChart**: Check vendor licensing terms
- **SciChart**: Commercial license required
- **CanvasJS**: Commercial license required for commercial use
- **D3.js**: BSD 3-Clause License

## Summary

This comprehensive chart comparison project now includes **7 different charting libraries**, each with their own strengths:

- **PixiJS**: Best for game-like visualizations and WebGL performance
- **ECharts**: Excellent all-around choice with great optimization features
- **Highcharts**: Professional charts with extensive business features
- **iChart**: Good balance of performance and interactivity
- **SciChart**: Superior for scientific and real-time applications
- **CanvasJS**: Easy to use with responsive design focus
- **D3.js**: Ultimate flexibility for custom visualizations

All projects follow the same architecture and UI patterns, making it easy to compare performance, features, and implementation approaches across different charting technologies.
