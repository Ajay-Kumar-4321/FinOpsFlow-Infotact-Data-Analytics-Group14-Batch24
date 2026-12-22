WITH source_data AS (

    SELECT *
    FROM {{ source(
        'cloud_billing',
        'fact_unified_focus_billing'
    ) }}

),

staged_data AS (

    SELECT

        ProviderName,
        PublisherName,
        InvoiceIssuerName,

        BillingAccountId,
        BillingAccountName,
        SubAccountId,

        BillingCurrency,

        BillingPeriodStart,
        BillingPeriodEnd,

        ChargePeriodStart,
        ChargePeriodEnd,

        CAST(
            ChargePeriodStart AT TIME ZONE 'UTC'
            AS DATE
        ) AS BillingDate,

        CAST(
            DATE_TRUNC(
                'month',
                ChargePeriodStart AT TIME ZONE 'UTC'
            ) AS DATE
        ) AS BillingMonth,

        ChargeCategory,
        ChargeClass,

        ServiceName,
        ServiceCategory,

        ResourceId,
        RegionId,

        ConsumedQuantity,
        ConsumedUnit,

        PricingQuantity,
        PricingUnit,

        BilledCost,
        EffectiveCost,
        ListCost,
        ContractedCost,

        ListUnitPrice,
        ContractedUnitPrice,

        x_SourceUnitPrice,

        x_Environment AS Environment,
        x_CostCenter AS CostCenter

    FROM source_data

)

SELECT *
FROM staged_data