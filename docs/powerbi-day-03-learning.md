# Power BI Day 3 – DAX Measures & Cloud Cost Analysis

## Project
FinOpsFlow – Cloud Cost Intelligence & Unit Economics Engine

## Dataset
Cloud_Cost

## Dataset Information
- Total Rows: 9
- Total Columns: 4
- Columns: Service, Cloud, Month, Cost

## DAX Measures Created

### 1. Total Cloud Cost
```dax
Total Cloud Cost = SUM(Cloud_Cost[Cost])
```
Result: ₹39,000

### 2. Total Records
```dax
Total Records = COUNTROWS(Cloud_Cost)
```
Result: 9

### 3. Average Cloud Cost
```dax
Average Cloud Cost = AVERAGE(Cloud_Cost[Cost])
```
Result: ₹4,333.33

### 4. Unique Services
```dax
Unique Services = DISTINCTCOUNT(Cloud_Cost[Service])
```
Result: 3

### 5. AWS Total Cost
```dax
AWS Total Cost =
CALCULATE(
    [Total Cloud Cost],
    Cloud_Cost[Cloud] = "AWS"
)
```
Result: ₹25,500

### 6. Azure Total Cost
```dax
Azure Total Cost =
CALCULATE(
    [Total Cloud Cost],
    Cloud_Cost[Cloud] = "Azure"
)
```
Result: ₹13,500

## KPI Cards Created
1. Total Cloud Cost – ₹39,000
2. Total Records – 9
3. Average Cloud Cost – ₹4,333.33
4. Unique Services – 3

## Charts Created
1. Cloud Provider Cost Comparison
2. Monthly Cloud Cost Comparison

## Monthly Cost Analysis

| Month | Total Cost |
|---|---:|
| Jan | ₹11,000 |
| Feb | ₹13,000 |
| Mar | ₹15,000 |

## Cloud Provider Analysis
- AWS Total: ₹25,500
- Azure Total: ₹13,500
- Overall Total: ₹39,000

## Learning Outcomes
- Learned DAX fundamentals.
- Created SUM, COUNTROWS, AVERAGE and DISTINCTCOUNT measures.
- Learned CALCULATE function.
- Created KPI Cards.
- Created cloud provider and monthly cost comparison charts.
- Formatted and validated the dashboard.

## Output
FinOpsFlow_Day3.pbix

## Status
Power BI Day 3 learning completed.