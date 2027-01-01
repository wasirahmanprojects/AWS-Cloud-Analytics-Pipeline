# AWS Cloud Analytics & E-Commerce Data Pipeline

Academic portfolio project | Sheridan College | December 2026

## Overview
An implemented serverless analytics workflow and a separate proposed retail cloud architecture. The project demonstrates cloud storage, schema discovery, SQL analytics, AI insight validation and cost planning.

## Implemented pipeline
Amazon S3 → AWS Glue Data Catalog → Amazon Athena → aggregate CSV → Claude AI → SQL verification. Athena queries S3 directly using catalog metadata.

[Workflow diagram](architecture/implemented-pipeline.md) · [Editable diagram](architecture/implemented-pipeline.drawio) · [Implementation notes](documentation/implementation.md)

| Metric | Result |
|---|---:|
| Orders | 1,895 |
| Total order value | $504,521.47 |
| Units | 2,457 |
| Categories | 6 |
| Multi-item orders | 472 (24.9%) |

![Order value by category](images/order-value-by-category.png)

Electronics accounted for 64.4% of total order value. Clothing ranked second by order count but fourth by order value. SQL validation corrected an AI claim that almost nobody purchased multiple items. Total order value includes pending and returned orders and is not realized revenue.

## Proposed retail architecture
Designed a Canada Central serverless data lake for 50 stores producing 500 MB/day, with three years of accessible history. Proposed DataSync, S3 lifecycle rules, Glue ETL, Athena, QuickSight, IAM, KMS and CloudTrail.

![Proposed architecture](architecture/proposed-retail-architecture.png)

Estimated monthly cost: USD $215.31 / CAD $301.97 versus CAD $500 budget. These are historical planning estimates, not actual savings. The proposed architecture was not deployed.

[Design notes](documentation/proposed-architecture.md) · [Pricing export](cost-estimation/aws-pricing-estimate.csv)

## Repository guide
- `architecture/`: original editable diagrams with account-specific identifiers replaced, plus proposed architecture image and workflow documentation.
- `sql/`: manual table definition, crawler schema reference and four original analytical queries.
- `results/`: original category export and locally recalculated aggregate results.
- `images/`: recreated category chart from verified data.
- `data/`: original authorized dataset and schema.
- `documentation/`: public-facing summaries of the original assessments.

## Reproduction
1. Use the included `data/ecommerce.csv` dataset.
2. Create a private S3 bucket and upload the CSV under `ecommerce/year=2024/`.
3. Configure Athena query output, IAM permissions and the `info50954_analytics` database. Replace the example bucket in the manual table SQL and run it.
4. Optionally run a Glue crawler into `info50954_glue`; the second SQL file documents its inferred schema and is not required for analysis.
5. Run the four business queries in Athena and compare results with the aggregate exports.
6. Delete unused resources to avoid charges.

## Limitations
Academic fictional data; included with redistribution permission confirmed by the author. SQL was sanitized but not rerun in AWS for this portfolio package. No production deployment or automated ETL is claimed for the implemented pipeline.

## Author
Wasi Rahman | [LinkedIn](https://www.linkedin.com/in/wasi-rahman-101/) | [GitHub](https://github.com/wasirahmanprojects)
