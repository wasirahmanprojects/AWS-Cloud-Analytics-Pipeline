# RetailCo proposed architecture

Fictional retailer: 50 stores, 500 MB daily POS CSV data, approximately 550 GB over three years, CAD $500 monthly budget.

Proposed Canada Central architecture: nightly DataSync ingestion to S3; raw data lifecycle transition after 90 days to Glacier Instant Retrieval; Glue crawler and Spark ETL to partitioned Parquet; Athena ad-hoc queries; QuickSight weekly dashboards for 2 authors and 50 readers. IAM, KMS and CloudTrail provide proposed access controls, encryption and auditing. Canadian residency is a case requirement, not a blanket PIPEDA requirement or proof of legal compliance.

Pricing calculator export: USD $215.31/month, converted using the assignment rate of 1.4025 CAD/USD to CAD $301.97/month, CAD $198.03 below budget. Historical estimate, not actual expenditure; taxes and usage variation may affect costs.

This architecture was designed, not deployed.
