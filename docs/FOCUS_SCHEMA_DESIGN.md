# FinOpsFlow - FOCUS Schema Design

## 1. Objective

Standardize AWS, Azure and GCP billing datasets
using a unified FOCUS-aligned schema.

## 2. Specification

Reference Version: FOCUS v1.2
Status: Partial FOCUS-aligned prototype

## 3. Supported Providers

- Amazon Web Services (AWS)
- Microsoft Azure
- Google Cloud Platform (GCP)

## 4. Target Schema

| Column | Data Type | Mapping Method |
|---|---|---|
| ProviderName | String | Mapped |
| PublisherName | String | Synthetic assumption |
| InvoiceIssuerName | String | Synthetic assumption |
| BillingAccountId | String | Synthetic assumption |
| BillingAccountName | String | Synthetic assumption |
| SubAccountId | String | Mapped |
| BillingCurrency | String | Mapped |
| BillingPeriodStart | DateTime | Derived |
| BillingPeriodEnd | DateTime | Derived |
| ChargePeriodStart | DateTime | Mapped |
| ChargePeriodEnd | DateTime | Derived |
| ChargeCategory | String | Synthetic assumption |
| ChargeClass | String | Null |
| ServiceName | String | Mapped |
| ServiceCategory | String | Transformed |
| ResourceId | String | Mapped |
| RegionId | String | Mapped |
| ConsumedQuantity | Decimal(18,2) | Mapped |
| ConsumedUnit | String | Mapped |
| PricingQuantity | Decimal(18,2) | Synthetic assumption |
| PricingUnit | String | Synthetic assumption |
| BilledCost | Decimal(18,8) | Synthetic assumption |
| EffectiveCost | Decimal(18,8) | Synthetic assumption |
| ListCost | Decimal(18,8) | Synthetic assumption |
| ContractedCost | Decimal(18,8) | Synthetic assumption |
| ListUnitPrice | Decimal(18,8) | Synthetic assumption |
| ContractedUnitPrice | Decimal(18,8) | Synthetic assumption |
| x_SourceUnitPrice | Decimal(18,8) | Mapped |
| x_Environment | String | Mapped |
| x_CostCenter | String | Mapped |

## 5. Normalization Rules

- NR01: Provider Standardization - Use AWS, Azure and GCP
- NR02: Date Standardization - Convert timestamps to UTC
- NR03: Charge Period - Derive daily start and end timestamps
- NR04: Billing Period - Derive monthly start and end timestamps
- NR05: Currency Standardization - Convert currency codes to uppercase
- NR06: Service Classification - Map services to target categories
- NR07: Financial Precision - Preserve costs using eight decimal places
- NR08: Cost Normalization - Derive costs using synthetic billing assumptions
- NR09: Billing Account - Assign synthetic parent account per provider
- NR10: Business Metadata - Preserve environment and cost center
- NR11: Charge Classification - Assign Usage category and null ChargeClass
- NR12: Schema Enforcement - Apply target column order and data types

## 6. Billing Assumptions

- SpecificationVersion: FOCUS v1.2
- ComplianceStatus: Partial - FOCUS-aligned prototype
- BillingPeriod: Calendar month
- ChargePeriod: One calendar day in UTC
- ChargeCategory: Usage
- ChargeClass: None
- Discounts: None assumed
- Commitments: None assumed
- Taxes: None assumed
- Credits: None assumed
- BillingAccount: Synthetic parent account per provider
- Publisher: Same as provider for synthetic data
- InvoiceIssuer: Same as provider for synthetic data
- EffectiveCost: Source cost under synthetic assumptions
- BilledCost: Equal to EffectiveCost
- ListCost: Equal to EffectiveCost
- ContractedCost: Equal to EffectiveCost
- PricingQuantity: Equal to ConsumedQuantity
- PricingUnit: Equal to ConsumedUnit
- ListUnitPrice: Equal to source unit price
- ContractedUnitPrice: Equal to source unit price

## 7. Sample Validation Results

- Sample Records: 300
- Target Columns: 30
- Total Tests: 19
- Passed Tests: 19
- Failed Tests: 0
- Original Cost: 21793.16026489 USD
- Effective Cost: 21793.16026489 USD

## 8. Limitations

- Billing datasets are synthetically generated.
- Billing accounts and billing periods are derived.
- Discounts, credits, taxes and commitments are not modeled.
- Pricing arithmetic requires additional validation.
- The target schema does not include every required FOCUS column.
- Full FOCUS compliance has not yet been established.

## 9. Next Phase

- AWS billing normalization
- Azure billing normalization
- GCP billing normalization
- Full dataset financial reconciliation
- dbt transformation models
- Large-scale performance benchmarking

## 10. Reference

https://focus.finops.org/docs/specification/v1-2/
