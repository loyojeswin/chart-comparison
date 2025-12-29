const fs = require('fs');

function generateSalesData(count = 10000) {
    const data = [];
    const regions = ['North', 'South', 'East', 'West', 'Central'];
    const months = [
        '2023-01', '2023-02', '2023-03', '2023-04', '2023-05', '2023-06',
        '2023-07', '2023-08', '2023-09', '2023-10', '2023-11', '2023-12',
        '2024-01', '2024-02', '2024-03', '2024-04', '2024-05', '2024-06',
        '2024-07', '2024-08', '2024-09', '2024-10', '2024-11', '2024-12'
    ];
    
    for (let i = 1; i <= count; i++) {
        const baseValue = Math.floor(Math.random() * 5000) + 500;
        const seasonalMultiplier = 0.8 + (Math.sin((i / count) * Math.PI * 4) * 0.4);
        const value = Math.floor(baseValue * seasonalMultiplier);
        
        data.push({
            category: `Product_${i}`,
            value: value,
            month: months[Math.floor(Math.random() * months.length)],
            region: regions[Math.floor(Math.random() * regions.length)],
            subcategory: `SubCat_${Math.floor(i / 100) + 1}`,
            timestamp: new Date(2023, Math.floor(Math.random() * 24), Math.floor(Math.random() * 28) + 1).toISOString()
        });
    }
    
    return data;
}

// Generate different dataset sizes
const smallSample = generateSalesData(100);
fs.writeFileSync('./shared-data/sales-data-sample.json', JSON.stringify(smallSample, null, 2));
console.log('Generated 100 data points in sales-data-sample.json');

const mediumData = generateSalesData(10000);
fs.writeFileSync('./shared-data/sales-data-medium.json', JSON.stringify(mediumData, null, 2));
console.log('Generated 10,000 data points in sales-data-medium.json');

const largeData = generateSalesData(100000);
fs.writeFileSync('./shared-data/sales-data-large.json', JSON.stringify(largeData, null, 2));
console.log('Generated 100,000 data points in sales-data-large.json');

// Keep the old full.json for backward compatibility
fs.writeFileSync('./shared-data/sales-data-full.json', JSON.stringify(mediumData, null, 2));
console.log('Generated 10,000 data points in sales-data-full.json (backward compatibility)');
