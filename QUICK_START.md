# Quick Start Guide

## 🚀 Getting Started in 3 Steps

### 1. Prerequisites
- Java 17+
- Maven 3.6+
- Modern web browser (Chrome recommended)

### 2. Run the Demo
Choose one of these options:

#### Option A: Automated (Windows)
```bash
run-both.bat
```

#### Option B: Automated (Linux/Mac)
```bash
chmod +x run-both.sh
./run-both.sh
```

#### Option C: Manual
```bash
# Terminal 1 - ECharts
cd echarts-project
mvn spring-boot:run

# Terminal 2 - Highcharts  
cd highcharts-project
mvn spring-boot:run
```

### 3. Access Applications
- **ECharts Demo**: http://localhost:8080
- **Highcharts Demo**: http://localhost:8081

## 🎯 What to Test

1. **Load Sample Data** (100 points) - Quick performance baseline
2. **Load Full Dataset** (10,000 points) - Stress test
3. **Run Benchmarks** - Automated performance comparison
4. **Toggle Settings** - Test different configurations

## 📊 Key Features to Compare

### Performance Metrics
- Data load time
- Render time  
- Memory usage
- Animation FPS

### Visual Quality
- Chart appearance
- Animation smoothness
- Interactivity
- Responsiveness

### Configuration Options
- **ECharts**: Canvas/SVG renderer, animation settings
- **Highcharts**: Boost threshold, GPU acceleration

## 🔍 Understanding Results

### ECharts Strengths
- Lower memory usage (~25MB vs ~30MB)
- Open source (Apache License)
- Extensive customization options
- Excellent Canvas performance

### Highcharts Strengths  
- Faster rendering (~180ms vs ~200ms for 10K points)
- Built-in export features
- Professional support available
- Automatic WebGL optimization

## 📈 Benchmark Results

Typical performance on standard laptop:

| Library | Load Time | Render Time | Memory | License |
|---------|-----------|-------------|---------|---------|
| ECharts | ~50ms | ~200ms | ~25MB | Free |
| Highcharts | ~45ms | ~180ms | ~30MB | Commercial* |

*Free for non-commercial use

## 🛠️ Troubleshooting

### Port Conflicts
- ECharts uses port 8080
- Highcharts uses port 8081
- Change in `application.properties` if needed

### Performance Issues
- Disable animations for large datasets
- Use Chrome for best WebGL support
- Close other browser tabs during testing

### Memory Issues
- Start with sample dataset (100 points)
- Monitor browser memory usage
- Refresh page between tests

## 📚 Next Steps

1. Review `COMPARISON_REPORT.md` for detailed analysis
2. Check individual project READMEs for specific features
3. Modify datasets in `shared-data/` for custom testing
4. Explore source code for implementation details

---

**Ready to compare?** Start both applications and see the difference! 🚀
