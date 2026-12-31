# Implementation notes

- S3 in us-east-1: versioning, blocked public access, disabled ACLs, SSE-S3 encryption. Raw CSV stored under ecommerce/year=2024/.
- Athena: manually typed external table, partition registered using MSCK REPAIR TABLE.
- Glue crawler: discovered schema and partition in a separate catalog table; inferred string/double/bigint types. Manual table selected for analysis.
- Four Athena queries evaluated category totals, overall totals, quantity distribution and order value per unit. Each reportedly scanned 129.81 KB.
- Aggregate category CSV was exported to Claude for analysis. Three claims were checked against SQL results.
- A separate lab tested Redshift; the report records a 133 ms count query versus 2.911 seconds for a similar Athena count. This is not a controlled benchmark.

## AI validation
| Claim | Result | Evidence |
|---|---|---|
| Electronics dominates | Confirmed | $324,833.86 / $504,521.47 = 64.4% |
| Almost nobody buys a second item | Overstated | 472 / 1,895 orders = 24.9% |
| Clothing has high volume but low revenue | Confirmed in relative terms | 416 orders, second by order count; $44,618.78, fourth by value |

Recommendations: diversify category exposure and test product bundles. These are hypotheses, not measured business outcomes.
