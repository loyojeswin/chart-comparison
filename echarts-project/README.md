# ECharts Performance Demo

## Overview
This Spring Boot application demonstrates high-performance bar chart rendering using Apache ECharts with Canvas/WebGL optimization for large datasets.

## Key Features
- **Apache ECharts 5.4.3** with ECharts-GL for WebGL support
- **Canvas Renderer** with hardware acceleration
- **Large Dataset Mode** for datasets > 2,000 points
- **Progressive Rendering** for improved responsiveness
- **Performance Monitoring** with real-time metrics

## ECharts Advantages
- **Open Source**: Apache License 2.0, completely free
- **Canvas Performance**: Excellent performance with Canvas renderer
- **Large Dataset Support**: Built-in optimizations for big data
- **Rich Interactions**: Comprehensive interaction capabilities
- **Customization**: Extensive theming and styling options

## Performance Optimizations
```javascript
// Large dataset optimization
large: true,
largeThreshold: 2000,

// Progressive rendering
progressive: 400,
progressiveThreshold: 3000,

// Dirty rectangle optimization
useDirtyRect: true
```

## Setup
```bash
mvn spring-boot:run
```
Access at: http://localhost:8080

## API Endpoints
- `GET /` - Main chart interface
- `GET /api/data/sample` - 100 data points
- `GET /api/data/full` - 10,000 data points

## Configuration Options
- **Renderer**: Canvas (recommended) or SVG
- **Animation**: Enable/disable for performance testing
- **Large Mode**: Automatic activation for datasets > 2,000 points

## Expected Performance
- **Load Time**: ~50ms for 10K points
- **Render Time**: ~200ms for 10K points
- **Memory Usage**: ~25MB for large datasets
- **Animation FPS**: 60fps for smaller datasets
