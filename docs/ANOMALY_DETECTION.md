# FinOpsFlow – Cloud Cost Anomaly Detection

## Objective

Identify unexpected cloud resource expenditure using historical spending patterns and generate severity-based alerts.

## Implementation

- Used the existing DuckDB database containing one million synthetic cloud billing records.
- Selected the 100 highest-spending resources for resource-level monitoring.
- Aggregated billing records into daily resource expenditure.
- Implemented a rolling 30-day historical spending baseline with a minimum of seven historical observations.
- Calculated anomaly thresholds using historical mean and three standard deviations.
- Applied additional minimum cost spike and excess expenditure conditions.
- Implemented severity classification and configurable webhook alert functionality.

## Detection Results

| Metric | Result |
|---|---:|
| Monitored resources | 100 |
| Total observations | 11,253 |
| Eligible observations | 9,178 |
| Insufficient history | 2,075 |
| Normal observations | 8,939 |
| Detected anomalies | 239 |
| Anomaly rate among eligible observations | 2.60% |
| Total anomalous excess cost | $64,554.70 |

## Severity Distribution

| Severity | Anomalies | Excess Cost |
|---|---:|---:|
| Critical | 2 | $1,251.47 |
| High | 132 | $41,728.58 |
| Medium | 105 | $21,574.64 |
| Low | 0 | $0.00 |

## Key Business Insights

- High-severity anomalies contribute approximately 64.64% of total anomalous excess expenditure.
- The largest detected anomaly occurred in Azure Synapse Analytics on January 27, 2025.
- Actual expenditure reached $833.93 against a historical baseline of $136.04.
- The resource recorded an estimated excess expenditure of $697.90.

## Validation

- All eight anomaly validation tests passed.
- Artificial cost spike detection test passed.
- Webhook payload generation and simulation completed successfully.
- Power BI datasets and analytical reports exported successfully.

## Generated Files

- resource_cost_monitoring.csv
- cloud_cost_anomalies.csv
- daily_anomaly_summary.csv
- anomaly_severity_summary.csv
- anomaly_detection_validation.csv

## Limitations

The analysis monitors 100 selected resources rather than the entire cloud infrastructure. Missing billing days are treated as unobserved days. Detection thresholds and severity levels are configurable business rules.

The webhook was tested in simulation mode; live delivery requires a configured endpoint. All expenditure results are based on synthetic data and do not represent confirmed financial losses or recoverable savings.

## Next Steps

Integrate anomaly detection results into Power BI, develop a cloud expenditure Sankey diagram, and complete final project validation.