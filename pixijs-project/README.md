# PixiJS Chart Performance Demo

A Spring Boot application demonstrating high-performance bar chart rendering using PixiJS WebGL technology.

## Features

### PixiJS Advantages
- **WebGL Acceleration**: Hardware-accelerated rendering using GPU
- **High Performance**: Handles 10,000+ individual bars smoothly
- **Efficient Batching**: Optimized sprite rendering for large datasets
- **Interactive Elements**: Smooth hover effects and tooltips
- **Animation Support**: 60 FPS animations with easing functions
- **Memory Efficient**: Optimized texture and sprite management
- **Cross-Platform**: Works on desktop and mobile devices

### Technical Optimizations
- **GPU Rendering**: WebGL-based rendering pipeline
- **Sprite Batching**: Efficient rendering of multiple bars
- **Viewport Culling**: Only renders visible elements
- **Texture Caching**: Reuses graphics for better performance
- **Real-time Metrics**: FPS monitoring and performance tracking
- **Responsive Design**: Automatic scaling for different screen sizes

## Setup Instructions

### Prerequisites
- Java 17 or higher
- Maven 3.6+
- Modern web browser with WebGL support

### Running the Application

1. **Navigate to project directory:**
   ```bash
   cd pixijs-project
   ```

2. **Run with Maven:**
   ```bash
   mvn spring-boot:run
   ```

3. **Access the application:**
   - Open browser to: http://localhost:8082
   - The application runs on port 8082 by default

### Alternative: Run All Projects
Use the provided scripts to run all three chart demos simultaneously:
- Windows: `run-both.bat`
- Linux/Mac: `run-both.sh`

## Performance Characteristics

### Expected Performance
- **Sample Data (100 points)**: < 5ms render time, 60 FPS
- **Full Dataset (10,000 points)**: < 50ms render time, 60 FPS
- **Memory Usage**: ~20-40MB for large datasets
- **WebGL Acceleration**: Automatic GPU utilization
- **Interactive Performance**: Smooth hover and tooltip responses

### Performance Monitoring
The application provides real-time metrics:
- **Render Time**: Initial chart creation time
- **FPS**: Real-time frame rate monitoring
- **Memory Usage**: JavaScript heap usage (Chrome only)
- **WebGL Status**: Hardware acceleration status
- **Visible Bars**: Number of rendered elements

## PixiJS Implementation Details

### Custom Bar Chart Engine
- Built from scratch using PixiJS primitives
- Efficient Graphics objects for bar rendering
- Custom scaling and positioning algorithms
- Interactive event handling for tooltips

### WebGL Optimizations
- Hardware-accelerated rendering pipeline
- Efficient sprite batching for multiple bars
- GPU-based transformations and effects
- Optimized texture management

### Animation System
- Smooth bar growth animations
- Staggered animation timing for visual appeal
- Easing functions for natural motion
- 60 FPS performance target

## Comparison with Other Libraries

### PixiJS Strengths
- **Raw Performance**: Fastest rendering for large datasets
- **WebGL Native**: Built for hardware acceleration
- **Flexibility**: Complete control over rendering pipeline
- **Gaming-Grade**: Proven in high-performance applications

### Considerations
- **Development Time**: Requires custom chart implementation
- **Learning Curve**: Lower-level API compared to chart libraries
- **Feature Set**: Need to build chart features from scratch
- **Browser Support**: Requires WebGL-capable browsers

## Data Handling

The application uses the same data structure as other projects:
- **Sample Dataset**: 100 data points for quick testing
- **Full Dataset**: 10,000 data points for performance testing
- **Data Format**: JSON with category, value, month, and region fields
- **Processing**: Groups data by category for visualization

## Browser Compatibility

### Supported Browsers
- Chrome 51+
- Firefox 51+
- Safari 10+
- Edge 79+

### WebGL Requirements
- WebGL 1.0 support required
- Hardware acceleration recommended
- Fallback to Canvas 2D if WebGL unavailable

## Development Notes

### Architecture
- Spring Boot backend for data serving
- Thymeleaf templating for HTML delivery
- PixiJS frontend for chart rendering
- RESTful API for data endpoints

### Customization
- Modify `renderChart()` function for different chart types
- Adjust colors and styling in bar creation code
- Configure animation parameters for different effects
- Add new chart types using PixiJS primitives
