# Power BI Day 6 – Advanced DAX & Dashboard Learning

## 1. Objective

Learn Date Table creation, Time Intelligence functions, Drill Through, Tooltips and Advanced Dashboard development using Power BI.

## 2. Dataset Used

**Table Name:** Cloud_Cost

| Service | Cloud | Month | Cost |
|---|---|---|---:|
| EC2 | AWS | Jan | 5000 |
| S3 | AWS | Jan | 2000 |
| Azure VM | Azure | Jan | 4000 |
| EC2 | AWS | Feb | 6000 |
| S3 | AWS | Feb | 2500 |
| Azure VM | Azure | Feb | 4500 |
| EC2 | AWS | Mar | 7000 |
| S3 | AWS | Mar | 3000 |
| Azure VM | Azure | Mar | 5000 |

**Total Cloud Cost:** ₹39,000

## 3. Step 1 – MonthDate Calculated Column

```dax
MonthDate =
SWITCH(
    Cloud_Cost[Month],
    "Jan", DATE(2026, 1, 1),
    "Feb", DATE(2026, 2, 1),
    "Mar", DATE(2026, 3, 1)
)
```

**Purpose:** Convert month text values into actual dates.

## 4. Step 2 – Calendar Function

```dax
Date_Table =
CALENDAR(
    DATE(2026, 1, 1),
    DATE(2026, 12, 31)
)
```

**Purpose:** Create a Date Table containing 365 dates for 2026.

## 5. Step 3 – Relationship

Created a relationship between:

- Date_Table[Date]
- Cloud_Cost[MonthDate]

Relationship settings:

- Cardinality: One to Many (1:*)
- Cross Filter Direction: Single
- Active Relationship: Yes

**Purpose:** Connect the Date Table with Cloud Cost data.

## 6. Step 4 – TOTALYTD Function

```dax
YTD Cost =
TOTALYTD(
    [Total Cloud Cost],
    Date_Table[Date]
)
```

**Purpose:** Calculate Year-to-Date Cloud Cost.

Expected cumulative values:

- January: ₹11,000
- February: ₹24,000
- March: ₹39,000

## 7. Step 5 – DATESMTD Function

```dax
MTD Cost =
CALCULATE(
    [Total Cloud Cost],
    DATESMTD(Date_Table[Date])
)
```

**Purpose:** Calculate Month-to-Date Cost.

February MTD Cost: ₹13,000.

## 8. Step 6 – DATESQTD Function

```dax
QTD Cost =
CALCULATE(
    [Total Cloud Cost],
    DATESQTD(Date_Table[Date])
)
```

**Purpose:** Calculate Quarter-to-Date Cost.

March QTD Cost: ₹39,000.

## 9. Step 7 – Drill Through

**Purpose:** Navigate from a summary dashboard to a detailed report.

Steps:
1. Create a new report page named Cloud Details.
2. Add Cloud_Cost[Cloud] to the Drill-through filters area.
3. Add a Table visual.
4. Add Service, Month and Cost fields.
5. Return to the main dashboard.
6. Right-click the AWS bar.
7. Select Drill through → Cloud Details.

Expected AWS detailed cost: ₹25,500.

Expected Azure detailed cost: ₹13,500.

## 10. Step 8 – Tooltip

**Purpose:** Display additional information when hovering over a chart.

Example:
- AWS: ₹25,500
- Azure: ₹13,500

## 11. Step 9 – Advanced Dashboard

Planned dashboard components:

1. Total Cloud Cost KPI Card
2. AWS Cost KPI Card
3. Azure Cost KPI Card
4. Average Cost KPI Card
5. Total Records KPI Card
6. Cloud Provider Cost Comparison
7. Monthly Cloud Cost Analysis
8. Service Cost Analysis
9. Cloud and Month slicers
10. YTD Cost KPI

## 12. Expected Results

| Metric | Value |
|---|---:|
| Total Cloud Cost | ₹39,000 |
| AWS Cost | ₹25,500 |
| Azure Cost | ₹13,500 |
| Average Cost | ₹4,333.33 |
| Total Records | 9 |
| February MTD Cost | ₹13,000 |
| March QTD Cost | ₹39,000 |

## 13. Key Learnings

- Created a Date Table using CALENDAR.
- Learned Date Table relationships.
- Practiced TOTALYTD, DATESMTD and DATESQTD.
- Understood Drill Through navigation.
- Learned Tooltip functionality