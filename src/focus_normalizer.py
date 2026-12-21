
import json
import pandas as pd
import pyarrow as pa

from pathlib import Path
from decimal import Decimal, ROUND_HALF_EVEN


class FocusNormalizer:

    def __init__(self, config_path):

        self.config_path = Path(config_path)

        self.provider_mappings = self.load_json(
            "focus_column_mappings.json"
        )

        self.service_mapping = self.load_json(
            "focus_service_mapping.json"
        )

        self.schema_config = self.load_json(
            "focus_target_schema.json"
        )

        self.assumptions = self.load_json(
            "focus_assumptions.json"
        )

        self.arrow_schema = self.build_schema()


    def load_json(self, file_name):

        with open(
            self.config_path / file_name,
            "r",
            encoding="utf-8"
        ) as file:

            return json.load(file)


    def build_schema(self):

        type_mapping = {

            "String": pa.string(),

            "DateTime": pa.timestamp(
                "us", tz="UTC"
            ),

            "Decimal(18,2)":
                pa.decimal128(18, 2),

            "Decimal(18,8)":
                pa.decimal128(18, 8)
        }

        return pa.schema([

            pa.field(
                column["ColumnName"],
                type_mapping[column["DataType"]]
            )

            for column in
            self.schema_config["Columns"]
        ])


    @staticmethod
    def convert_decimal(value, scale=8):

        if pd.isna(value):
            return None

        return Decimal(str(value)).quantize(
            Decimal("1").scaleb(-scale),
            rounding=ROUND_HALF_EVEN
        )


    def map_columns(self, df, provider):

        if provider not in self.provider_mappings:

            raise ValueError(
                f"Unsupported provider: {provider}"
            )

        mapping = self.provider_mappings[provider]

        missing = (
            set(mapping.keys()) - set(df.columns)
        )

        if missing:

            raise ValueError(
                f"Missing source columns: {missing}"
            )

        if len(set(mapping.values())) != len(mapping):

            raise ValueError(
                "Duplicate mapping targets detected."
            )

        mapped_df = (
            df[list(mapping.keys())]
            .rename(columns=mapping)
            .copy()
        )

        mapped_df["ProviderName"] = provider

        return mapped_df


    def normalize(self, df, provider):

        data = self.map_columns(df, provider)

        # Standardize currency

        data["BillingCurrency"] = (
            data["BillingCurrency"]
            .str.strip()
            .str.upper()
        )

        # Standardize charge periods

        data["ChargePeriodStart"] = (
            pd.to_datetime(
                data["ChargePeriodStart"],
                utc=True,
                errors="raise"
            ).dt.normalize()
        )

        data["ChargePeriodEnd"] = (
            data["ChargePeriodStart"]
            + pd.Timedelta(days=1)
        )

        # Standardize billing periods

        data["BillingPeriodStart"] = (
            data["ChargePeriodStart"]
            .map(lambda date: date.replace(day=1))
        )

        data["BillingPeriodEnd"] = (
            data["BillingPeriodStart"]
            + pd.offsets.MonthBegin(1)
        )

        # Standardize service categories

        data["ServiceCategory"] = (
            data["ServiceName"]
            .map(self.service_mapping)
        )

        if data["ServiceCategory"].isna().any():

            unmapped = data.loc[
                data["ServiceCategory"].isna(),
                "ServiceName"
            ].unique()

            raise ValueError(
                f"Unmapped services: {unmapped}"
            )

        # Synthetic billing account information

        data["BillingAccountId"] = (
            provider + "-BILLING-001"
        )

        data["BillingAccountName"] = (
            provider + " Billing Account"
        )

        data["PublisherName"] = provider

        data["InvoiceIssuerName"] = provider

        # Charge classification

        data["ChargeCategory"] = "Usage"

        data["ChargeClass"] = None

        # Financial precision

        data["ConsumedQuantity"] = (
            data["ConsumedQuantity"]
            .map(
                lambda value:
                self.convert_decimal(value, 2)
            )
        )

        for column in [
            "x_SourceUnitPrice",
            "SourceCost"
        ]:

            data[column] = data[column].map(
                lambda value:
                self.convert_decimal(value, 8)
            )

        # Pricing normalization

        data["PricingQuantity"] = (
            data["ConsumedQuantity"]
        )

        data["PricingUnit"] = (
            data["ConsumedUnit"]
        )

        data["ListUnitPrice"] = (
            data["x_SourceUnitPrice"]
        )

        data["ContractedUnitPrice"] = (
            data["x_SourceUnitPrice"]
        )

        # Cost normalization
        # Synthetic usage-only billing assumption

        for column in [
            "EffectiveCost",
            "BilledCost",
            "ListCost",
            "ContractedCost"
        ]:

            data[column] = data["SourceCost"]

        # Enforce target column order

        normalized_df = data[
            self.arrow_schema.names
        ].copy()

        # Validate required values

        required_columns = [
            column
            for column in self.arrow_schema.names
            if column != "ChargeClass"
        ]

        if normalized_df[
            required_columns
        ].isna().any().any():

            raise ValueError(
                "Missing required values detected."
            )

        # Enforce Arrow data types

        arrow_table = pa.Table.from_pandas(
            normalized_df,
            schema=self.arrow_schema,
            preserve_index=False,
            safe=True
        )

        return normalized_df, arrow_table


    def calculate_source_cost(self, df, provider):

        mapping = self.provider_mappings[provider]

        cost_column = next(
            source
            for source, target in mapping.items()
            if target == "SourceCost"
        )

        return sum(

            (
                self.convert_decimal(value, 8)

                for value in df[cost_column]
            ),

            Decimal("0")
        )
