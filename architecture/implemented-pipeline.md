# Implemented pipeline

```mermaid
flowchart LR
 A[2024 e-commerce CSV] --> B[Amazon S3]
 B --> C[AWS Glue crawler]
 C --> D[Glue Data Catalog]
 D --> E[Amazon Athena]
 B --> E
 E --> F[Aggregate CSV]
 F --> G[Claude AI analysis]
 G --> H[SQL verification]
```

Athena used the manually typed external table rather than the crawler-inferred table. The crawler catalogued data; no Glue ETL job was deployed in this implementation.
