# W2 - Day 1 Learning - 14 December 2026
## 1. FOCUS Introduction
- Learned the basics of FinOps Open Cost and Usage Specification (FOCUS).
- Understood why cloud billing data needs standardization across providers.
## 2. AWS CUR to FOCUS Mapping
Practiced preliminary mapping of AWS CUR columns:
| AWS CUR Column | Candidate FOCUS Column |
|---|---|
| bill_payer_account_id | BillingAccountId |
| line_item_usage_account_id | SubAccountId |
| line_item_product_code | ServiceName |
| line_item_resource_id | ResourceId |
| line_item_usage_amount | UsageQuantity |
| line_item_unblended_cost | BilledCost |
Note: These are preliminary mappings. Official FOCUS semantics must be checked before finalizing.
## 3. Source Column Validation
- Created focus_mapping.py.
- Created validate_focus_mapping.py.
- Verified that all six AWS CUR source columns exist in the Parquet file.
## 4. Data Type Validation
- Created validate_focus_datatypes.py.
- Inspected AWS CUR column data types using DuckDB DESCRIBE.
| AWS CUR Column | Data Type |
|---|---|
| bill_payer_account_id | BIGINT |
| line_item_usage_account_id | BIGINT |
| line_item_product_code | VARCHAR |
| line_item_resource_id | VARCHAR |
| line_item_usage_amount | DOUBLE |
| line_item_unblended_cost | DOUBLE |
## 5. Learning Outcome
- Understood preliminary AWS-to-FOCUS mapping.
- Learned how to validate source columns and data types using DuckDB.
- Actual FOCUS normalization and EffectiveCost implementation are pending task allocation and semantic validation.
